import argparse
import json
import logging
import os
import os.path
import platform
import re
import signal
import subprocess
import sys
import time

from concurrent.futures import ThreadPoolExecutor, as_completed
from concurrent.futures import ProcessPoolExecutor, Future
from datetime import datetime, timedelta
from fnmatch import fnmatch

import numpy
from prettytable import PrettyTable
from rich import box
from rich.console import Console
from rich.panel import Panel
from rich.table import Table
from rich.layout import Layout
from rich.live import Live
from rich.text import Text
from rich.progress import Progress, BarColumn, TextColumn, TimeElapsedColumn, TimeRemainingColumn
import concurrent.futures

from datetime import datetime

logger = logging.getLogger(__name__)

def get_all_files_in_subdirs(dir, pattern="*"):
    res = []
    if os.path.isdir(dir):
        res = []
        for path, subdirs, files in os.walk(dir):
            for name in files:
                if fnmatch(name, pattern):
                    res = res + [os.path.join(path, name)]
    elif os.path.isfile(dir):
        if fnmatch(dir, pattern):
            res = [dir]
    return res


def read_config(config_path):
    with open(config_path, 'r') as f:
        cfg = json.load(f)
    return cfg

def percentage_of(x,y):
    return (float(x)/float(y)) * 100.0

def run_exp_on_problem(problem, CMD, time_out):

    start_time = time.time()
    # We add 10s to the timeout, but the whole command should already run within the system
    # timeout command as set above. Hence, the additional 10s should never occur
    CMD = CMD + ["--",problem]

    if sys.platform == 'win32':
        proc = subprocess.Popen(
            CMD,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            creationflags=subprocess.CREATE_NEW_PROCESS_GROUP,
            text=True  # Get output as string instead of bytes
        )
    else:
        proc = subprocess.Popen(
            CMD,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            preexec_fn=os.setsid,
            text=True
        )

    stdout = ""
    stderr = ""
    ret_code = None

    try:
        # Wait for the process to finish with timeout
        stdout, stderr = proc.communicate(timeout=time_out+10)

        ret_code = proc.returncode


    except subprocess.TimeoutExpired:
        stderr = f"Timed out."
        ret_code = 124

        # Kill the entire process group
        try:
            if sys.platform == 'win32':
                proc.send_signal(signal.CTRL_BREAK_EVENT)
            else:
                os.killpg(os.getpgid(proc.pid), signal.SIGTERM)
        except Exception as e:
            stderr += f"\nFailed to terminate: {e}"

        # Wait and force kill if needed
        try:
            proc.wait(timeout=5)
        except Exception as e:
            stderr += f"\nFailed to wait for termination: {e}"

        if proc.poll() is None:
            proc.kill()
            stderr += "\nForce killed after termination attempt"

    # Clean up child processes even if completed
    try:
        proc.wait()
    except Exception:
        pass


    #res = subprocess.run(CMD , timeout=int(cfg["timeout"]) + 10, capture_output=True,
    #                     text=True)
    elapsed_time = time.time() - start_time

    size = "N/A"
    match_re = re.search(r'size:\s*(\d+)', stdout)
    if match_re:
        size = match_re.group(1)

    total_seconds = "N/A"
    match_re = re.search(r'time:(\d+:\d{2}:\d{2}\.\d+)', stdout)
    if match_re:
        some_t = match_re.group(1)
        t = datetime.strptime(some_t, "%H:%M:%S.%f")
        total_seconds = int(timedelta(hours=t.hour, minutes=t.minute, seconds=t.second, microseconds=t.microsecond)
                            .total_seconds())

    STATUS = "UNKNOWN"
    STDERR = "N/A"
    if ret_code == 0:
        STATUS = "SUCCESS"
        logger.info(f"Running experiment on {problem} completed successfully in {total_seconds}s")
    elif ret_code in [124, 137]:
        STATUS = "TIMEOUT"
        logger.info(f"Running experiment on {problem} timed out")
    else:
        STATUS = "FAIL"
        STDERR = stderr
        logger.info(f"Running experiment on {problem} failed with return code {ret_code}")

    r_dict = {}
    r_dict["problem"] = problem
    r_dict["status"] = STATUS
    r_dict["size"] = size
    r_dict["reported_time"] = total_seconds
    r_dict["returncode"] = ret_code
    r_dict["WC_time"] = int(elapsed_time)
    r_dict["stderr"] = STDERR
    r_dict["cmd"] = " ".join(CMD)

    return r_dict



class Experiment:

    def __init__(self, arg):
        self.arg = arg
        self.cfg = read_config(arg.exp_cfg)
        os.makedirs(self.cfg["result_dir"], exist_ok=True)

        self.timeout_cmd = None
        if platform.system() == "Linux":
            self.timeout_cmd = "timeout"
        else:
            print("timeout command has not been set for your system. Please adjust the script.")
            exit(1)

        # init logging
        self.logfile = os.path.join(self.cfg["result_dir"], self.cfg["log_file"])
        logging.basicConfig(filename=str(self.logfile), level=logging.INFO)

        self.timeout = int(self.cfg["timeout"])

        self.res_file = os.path.join(self.cfg["result_dir"], "experiments_{}_{}.json".format(arg.method, time.strftime('%d-%m-%y_%H_%M')))
        self.problem_files = get_all_files_in_subdirs(arg.problem_set, "*.smt2")

        # build command
        self.CMD = [self.timeout_cmd, str(self.timeout), self.cfg["python"], "src/main.py"]
        # method
        self.CMD += ["--method", arg.method, "--solver", arg.chc_solver]
        # linear
        if arg.method_args:
            self.CMD = self.CMD + ["--method-args"] + arg.method_args

        if arg.linear:
            self.CMD += ["--linear"]
        # sat solver
        if arg.sat_solver:
            self.CMD += ["--sat_solver", arg.sat_solver]

        self.result_list = []
        self.succ_timing_list = []

        self.exp_runtime = None
        self.exp_start = None
        # for printing
        self.console = Console()

        # parallelism
        self.experiments_parallel = int(arg.exp_para)


    def save_exp_results_to_file(self):
        result_dict = {}
        result_dict["timeout"] = self.timeout
        result_dict["method"] = self.arg.method
        result_dict["method_args"] = self.arg.method_args
        result_dict["experiments_parallel"] = self.experiments_parallel

        result_dict["chc_solver"] = self.arg.chc_solver
        result_dict["sat_solver"] = self.arg.sat_solver
        result_dict["linear"] = self.arg.linear
        result_dict["problem_set"] = self.arg.problem_set
        result_dict["experiment_date"] = time.strftime('%d-%m-%y_%H_%M')
        result_dict["experiment_runtime"] = self.exp_runtime
        result_dict["result_list"] = self.result_list

        with open(self.res_file, 'w') as f:
            json.dump(result_dict, f, indent=4)


    def get_info_text(self):
        res = []
        res.append("{} Problem Files from \t\t{}\n".format(len(self.problem_files), self.arg.problem_set))
        res.append("CHC Solver: \t\t{}\n".format(self.arg.chc_solver))
        if self.arg.sat_solver:
            res.append("SAT Solver: \t\t{}\n".format(self.arg.sat_solver))
        else:
            res.append("SAT Solver: \t\tN/A\n")
        res.append("Timeout: \t\t{}\n".format(self.timeout))
        res.append("Method: \t\t{}\n".format(self.arg.method))
        if self.arg.method_args:
            res.append("Method Args: \t\t{}\n".format(" ".join(self.arg.method_args)))
        else:
            res.append("Method Args: \t\tN/A\n")

        total_run = len(self.result_list)

        res.append("Finished Problems: \t\t{}\n".format(total_run))
        res.append("Total Problems: \t\t{}\n".format(len(self.problem_files)))
        res.append("Time Running: \t\t{}\n".format(str(timedelta(seconds=int(time.time() - self.exp_start)))))
        res.append("Degree of Parallelism: \t\t{}\n".format(self.experiments_parallel))
        if len(self.succ_timing_list) > 0:
            res.append("AVG Time per Solved Problem: \t{:.2f}\n".format(numpy.average(self.succ_timing_list)))
            res.append("MAX Time p. Solved Problem: \t{:.2f}\n".format(numpy.max(self.succ_timing_list)))
            res.append("MIN Time p. Solved Problem: \t{:.2f}\n".format(numpy.min(self.succ_timing_list)))
            res.append("STDEV Time p. Solved Problem: \t{:.2f}\n".format(numpy.std(self.succ_timing_list)))

        return "".join(res)

    def render_current_results(self):
        text = Text()
        text.append(self.get_info_text())
        text=Panel(text, title="Info")

        # create table
        total_run = len(self.result_list)
        total_succ = len(list(filter(lambda x: x["status"] == "SUCCESS", self.result_list)))
        total_fail = len(list(filter(lambda x: x["status"] == "FAIL", self.result_list)))
        total_timeout = len(list(filter(lambda x: x["status"] == "TIMEOUT", self.result_list)))

        table = Table(title="Current Statistics",  show_lines=True, box=box.ROUNDED)
        table.add_column("", justify="left", no_wrap=True)
        table.add_column("#", justify="right", no_wrap=True)
        table.add_column("% of finished", justify="left", no_wrap=True)

        if total_run > 0:
            table.add_row("Success", str(total_succ), "{:.2f}%".format(percentage_of(total_succ, total_run)))
            table.add_row("Fail", str(total_fail), "{:.2f}%".format(percentage_of(total_fail, total_run)))
            table.add_row("Timeout", str(total_timeout), "{:.2f}%".format(percentage_of(total_timeout,total_run)))
            table.add_row("Completed", str(total_run), "{:.2f}% of all".format(percentage_of(total_run, len(self.problem_files))))

        show_N = 15
        runs = Table(title="Last {} Runs".format(show_N), show_lines=True)
        runs.add_column("CMD", justify="left", no_wrap=False)
        runs.add_column("Problem", justify="left", no_wrap=False)
        runs.add_column("Status", justify="right", no_wrap=False)
        runs.add_column("Time", justify="right", no_wrap=False)
        runs.add_column("ERROR", justify="right", no_wrap=False)

        for e in reversed(self.result_list[-show_N:]):
            problem =  os.path.basename(e["problem"])
            wc_time = "N/A"
            if "Negative and Positive Sets" in e["stderr"]:
                runs.add_row(e["cmd"], problem,  e["status"]+"/"+str(e["returncode"]), wc_time , "Neg/Pos not disjoint!")
            else:
                if "WC_time" in e:
                    wc_time = str(e["WC_time"])

                runs.add_row(e["cmd"], problem,  e["status"]+"/"+str(e["returncode"]), wc_time, e["stderr"])


        return text,table,runs

    def current_results_as_string(self):

        res = []
        res.append(self.get_info_text())

        total_run = len(self.result_list)
        total_succ = len(list(filter(lambda x: x["status"] == "SUCCESS", self.result_list)))
        total_fail = len(list(filter(lambda x: x["status"] == "FAIL", self.result_list)))
        total_timeout = len(list(filter(lambda x: x["status"] == "TIMEOUT", self.result_list)))

        if total_run > 0:
            res.append("Compl. Problems:\t\t{}\n".format(total_run))
            res.append("Success:\t\t{}/{} = {:.2f}%\n".format(total_succ, total_run, percentage_of(total_succ, total_run)))
            res.append("Fail:\t\t\t{}/{} = {:.2f}%\n".format(total_fail, total_run, percentage_of(total_fail, total_run)))
            res.append("Timeout:\t\t{}/{} = {:.2f}%\n".format(total_timeout, total_run, percentage_of(total_timeout,total_run)))

        return "".join(res)

    def print_result_table(self):
        t = PrettyTable(['#', 'Problem', 'Status', 'Size', 'Rep. Time (s)', 'WC Time (s)'])
        for i, e in enumerate(self.result_list):
            pr = os.path.relpath(e["problem"], self.arg.problem_set)
            t.add_row([i, pr, e["status"], e["size"], e["reported_time"], e["WC_time"]])
            if i >= self.arg.show_n - 1:
                break
        print(t)
        print("Experiments completed in {}. Results written to {}".format(str(timedelta(seconds=self.exp_runtime)), self.res_file))

    def print_last_cmds(self):
        t = PrettyTable(['CMD'])


    def run(self):
        print("Starting Experiments with {}s timeout ...".format(self.cfg["timeout"]))

        with Live(screen=True, console=self.console, refresh_per_second=10) as live:
            layout = Layout()
            layout.split(
                Layout(name="main", ratio=1),
                Layout(name="progress", size=3),
            )
            layout["main"].split_row(
                Layout(name="info", ratio=1),
                Layout(name="table", ratio=1),
                Layout(name="lastruns", ratio=2),
            )
            # Create progress instance
            progress = Progress(
                TextColumn("[progress.description]{task.description}"),
                BarColumn(),
                TextColumn("[progress.percentage]{task.percentage:>3.0f}%"),
                TimeElapsedColumn(),
                TimeRemainingColumn(),
                console=self.console,
                transient=True,
                auto_refresh=False,
            )
            task_id = progress.add_task("[cyan]Overall Progress", total=len(self.problem_files))

            self.exp_start = time.time()

            text, table,runs = self.render_current_results()
            layout["info"].update(text)
            layout["table"].update(table)
            layout["lastruns"].update(runs)
            layout["progress"].update(Panel(progress.get_renderable(), title="Progress", border_style="magenta"))
            progress.refresh()
            live.update(layout)
            with ThreadPoolExecutor(max_workers=self.experiments_parallel) as executor:
                futures = []
                for problem in self.problem_files:
                    logger.info("==================================================")
                    logger.info("Problem File: {}".format(problem))
                    logger.info("CHC Solver: {}".format(self.arg.chc_solver))
                    if self.arg.sat_solver:
                        logger.info("SAT Solver: {}".format(self.arg.sat_solver))
                    else:
                        logger.info("SAT Solver: N/A")
                    logger.info("Timeout: {}".format(self.timeout))
                    logger.info("Method: {}".format(self.arg.method))

                    future = executor.submit(run_exp_on_problem,problem, self.CMD, self.timeout)
                    #future.add_done_callback(callback)
                    futures.append(future)

                for future in as_completed(futures):
                    r_dict = future.result()
                    self.result_list.append(r_dict)
                    if r_dict["status"] == "SUCCESS":
                        self.succ_timing_list.append(r_dict["WC_time"])
                    # pretty printing
                    progress.advance(task_id, 1)
                    text, table,runs = self.render_current_results()
                    layout["info"].update(text)
                    layout["table"].update(table)
                    layout["lastruns"].update(runs)
                    layout["progress"].update(
                        Panel(progress.get_renderable(), title="Progress", border_style="magenta"))
                    progress.refresh()
                    live.update(layout)


            self.exp_runtime = int(time.time() - self.exp_start)



if __name__ == "__main__":

    parser = argparse.ArgumentParser(description='Run Experiments for CHC String Solver')
    parser.add_argument('--linear', action='store_true', default=False)
    parser.add_argument('--exp-cfg', default="experiments_config.json", help="Path to experiments config file.")
    parser.add_argument('--problem-set', help="Folder containing the problem files. We will take all files in folder and subfolders.", required=True)
    parser.add_argument('--method', required=True)
    parser.add_argument('--chc-solver', required=True)
    parser.add_argument('--sat-solver')
    parser.add_argument('--show-n', help="We print the first n results. Default: 30", default=5, type=int)
    parser.add_argument('--exp-para', help="How many experimental runs are run in parallel. Default: 1", default=1, type=int)
    parser.add_argument('--method-args', nargs='*', help="Method arguments given to the CHCString solver.")

    args = parser.parse_args()

    exp = Experiment(args)
    exp.run()
    exp.save_exp_results_to_file()
    print(exp.current_results_as_string())
    exp.print_result_table()