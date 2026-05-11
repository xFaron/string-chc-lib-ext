import matplotlib.pyplot as plt

benchmarks = [
    "one_token_pass",
    "two_token_pass",
    "three_token_pass"
]

ttt_times = [0.15, 0.28, 0.24]
lstar_times = [10, 10, 10]

x = range(len(benchmarks))

plt.figure(figsize=(8,5))

plt.bar(x, ttt_times, width=0.4, label='TTT')
plt.bar([i + 0.4 for i in x], lstar_times, width=0.4, label='LSTAR')

plt.xticks([i + 0.2 for i in x], benchmarks)

plt.ylabel("Runtime (seconds)")
plt.title("TTT vs LSTAR Runtime Comparison")

plt.legend()

plt.savefig("runtime_comparison.png")

print("Graph saved as runtime_comparison.png")