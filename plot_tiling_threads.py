import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.cm as cm
import numpy as np

# --- Load CSV file into DataFrame ---
df = pd.read_csv("results_Block_Size.csv")  # Make sure the CSV has headers: N,Iterations,Threads,Runtime_s,Block_size

# --- Plot ---
plt.figure(figsize=(10,6))

block_sizes = sorted(df['Block size'].unique())
colors = cm.viridis(np.linspace(0, 1, len(block_sizes)))  # Linear color mapping

for block_size, color in zip(block_sizes, colors):
    subset = df[df['Block size'] == block_size]
    plt.plot(subset['Threads'], subset['Runtime(s)'], marker='o', label=f'size={block_size}', color=color)

plt.xlabel("Threads")
plt.ylabel("Runtime (s)")
plt.title("Poisson Solver Runtime vs Threads for Different Block Sizes")
plt.xticks(range(0, 22, 2))
plt.grid(True, linestyle='--', alpha=0.5)
plt.legend(title="Block size")
plt.tight_layout()



plt.figure(figsize=(10,6))

threads_list = sorted(df['Threads'].unique())
colors = cm.viridis(np.linspace(0, 1, len(threads_list)))  # Linear color mapping

for thread_count, color in zip(threads_list, colors):
    subset = df[df['Threads'] == thread_count]
    plt.plot(subset['Block size'], subset['Runtime(s)'], marker='o', label=f'Threads={thread_count}', color=color)

plt.xlabel("Block size")
plt.ylabel("Runtime (s)")
plt.title("Poisson Solver Runtime vs Block Size for Different Thread Counts")
plt.grid(True, linestyle='--', alpha=0.5)
plt.legend(title="Threads")
plt.tight_layout()
plt.show()