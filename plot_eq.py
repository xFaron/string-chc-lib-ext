import matplotlib.pyplot as plt

benchmarks = [
    "one_token_pass",
    "two_token_pass",
    "three_token_pass"
]

ttt_eq = [1, 3, 3]
lstar_eq = [0, 0, 0]

x = range(len(benchmarks))

plt.figure(figsize=(8,5))

plt.bar(x, ttt_eq, width=0.4, label='TTT')
plt.bar([i + 0.4 for i in x], lstar_eq, width=0.4, label='LSTAR')

plt.xticks([i + 0.2 for i in x], benchmarks)

plt.ylabel("Equivalence Queries")
plt.title("TTT vs LSTAR EQ Comparison")

plt.legend()

plt.savefig("eq_comparison.png")

print("Graph saved as eq_comparison.png")