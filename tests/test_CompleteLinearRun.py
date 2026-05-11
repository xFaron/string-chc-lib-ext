import pathlib
import subprocess
import unittest

import src.config as config
import pathlib as pl

class TestCompleteLinearRun(unittest.TestCase):

    def set_up_lstar_ostrich_z3_noodler_cmd(self):
        # build command
        self.CMD = ["python", "src/main.py"]
        # method
        self.CMD += ["--method", "lstar", "--solver", "ostrich"]
        # linear
        self.CMD += ["--linear"]
        # sat solver
        self.CMD += ["--sat_solver",  "z3-noodler"]

    def set_up_sfa_learning_cmd(self):
        # build command
        self.CMD = ["python", "src/main.py"]
        # method
        self.CMD += ["--method", "sfa-learning", "--solver", "ostrich"]
        # linear
        self.CMD += ["--linear"]

    def set_up_sat_cmd(self):
        # build command
        self.CMD = ["python", "src/main.py"]
        # method
        self.CMD += ["--method", "sat", "--solver", "z3-noodler", "--sat_solver", "z3-noodler"]
        # linear
        self.CMD += ["--linear"]

    def test_config(self):
        self.assertIsNotNone(config.get_default_solver_from_config("ostrich"))
        self.assertIsNotNone(config.get_default_solver_from_config("z3-noodler"))
        self.assertIsNotNone(config.get_default_solver_from_config("java"))
        self.assertIsNotNone(config.get_default_solver_from_config("sfa-learner-jar"))
        self.assertTrue(pathlib.Path(config.get_default_solver_from_config("sfa-learner-jar")[0]).is_file())


    def test_test_lstar_with_ostrich(self):
        self.set_up_lstar_ostrich_z3_noodler_cmd()
        res = subprocess.run(self.CMD + ["tests/resources/linear/power-binary.smt2"], capture_output=True, text=True)
        self.assertEqual(res.returncode, 0)

    def test_test_sfa_learning(self):
        self.set_up_sfa_learning_cmd()
        res = subprocess.run(self.CMD + ["tests/resources/linear/power-binary.smt2"], capture_output=True, text=True)
        self.assertEqual(res.returncode, 0)

    def test_test_sat_method(self):
        self.set_up_sat_cmd()
        res = subprocess.run(self.CMD + ["tests/resources/linear/power-binary.smt2"], capture_output=True, text=True)
        self.assertEqual(res.returncode, 0)


if __name__ == '__main__':
    unittest.main()