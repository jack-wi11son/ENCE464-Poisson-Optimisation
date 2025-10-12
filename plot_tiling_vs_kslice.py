import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.cm as cm
import numpy as np

# --- Load CSV files ---
tiling_csv = "results_csv_801_tiles.csv"  # <-- replace with your tiling CSV
kslice_csv = "results_csv_801_kslice.csv"  # <-- replace with your k-slice CSV

df_tiling = pd.read_csv(tiling_csv)
df_kslice = pd.read_csv(kslice_csv)


df_tiling = pd.read_csv(tiling_csv)
df_kslice = pd.read_csv(kslice_csv)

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
plt.title("Poisson Solver: Tiling vs K-slice")
plt.grid(True, linestyle='--', alpha=0.5)
plt.legend()
plt.tight_layout()
plt.show()