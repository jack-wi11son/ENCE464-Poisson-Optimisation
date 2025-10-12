import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.cm as cm
import numpy as np

# --- Load CSV file ---
df = pd.read_csv("results_kslice_threads.csv")  # Columns: N,Iterations,Threads,Runtime(s)

# --- Get unique problem sizes ---
problem_sizes = sorted(df['N'].unique())
colors = cm.viridis(np.linspace(0, 1, len(problem_sizes)))

plt.figure(figsize=(10,6))

# --- Plot Threads vs Runtime for each N ---
for N, color in zip(problem_sizes, colors):
    subset = df[df['N'] == N]
    plt.plot(subset['Threads'], subset['Runtime(s)'], marker='o', label=f'N={N}', color=color)

plt.xlabel("Threads")
plt.ylabel("Runtime (s)")
plt.yscale('log')
plt.title("Poisson Solver Runtime vs Threads")
plt.xticks(range(0, 22, 2))  # Threads from 0 to 20, step 2
plt.grid(True, linestyle='--', alpha=0.5)
plt.legend(title="Problem size N")
plt.tight_layout()
plt.show()