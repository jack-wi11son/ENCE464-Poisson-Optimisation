import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.cm as cm
import numpy as np
import matplotlib.ticker as mticker

# --- Load CSV files ---
tiling_csv = "results_101_901_6t_tiling.csv"  # <-- replace with your tiling CSV
kslice_csv = "results_101_901_6t_kslice.csv"  # <-- replace with your k-slice CSV


df_tiling = pd.read_csv(tiling_csv, skiprows=2)
df_kslice = pd.read_csv(kslice_csv, skiprows=2)

# --- Prepare tiling data: average over repeated runs ---
tiling_avg = df_tiling.groupby('N')['Runtime(s)'].mean().reset_index()

# --- Prepare k-slice data: average over repeated runs ---
kslice_avg = df_kslice.groupby('N')['Runtime(s)'].mean().reset_index()

# --- Plot ---
plt.figure(figsize=(8,5))

plt.plot(tiling_avg['N'], tiling_avg['Runtime(s)'], marker='o', linestyle='-', label='Tiling (avg over block sizes)')
plt.plot(kslice_avg['N'], kslice_avg['Runtime(s)'], marker='x', linestyle='--', label='K-slice')


plt.xlabel("Problem size N")
plt.ylabel("Runtime (s)")
plt.xscale('log')
plt.yscale('log')

# Manually set x-ticks to 100,200,...900
plt.xticks([100,200,300,400,500,600,700,800,900], labels=[100,200,300,400,500,600,700,800,900])

plt.xlabel("Problem size N")
plt.ylabel("Runtime (s)")
plt.title("Poisson Solver: Tiling vs K-slice (log-log scale) (Tile size = 48)")
plt.grid(True, linestyle='--', alpha=0.5)
plt.legend()
plt.tight_layout()
plt.show()