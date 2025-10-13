#!/usr/bin/env python3
import csv
import sys
from pathlib import Path
import math
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import textwrap

csv_path = sys.argv[1] if len(sys.argv) > 1 else 'flag_matrix_N401_it100_T6_.csv'
out_png = Path(csv_path).with_suffix('.png')
out_svg = Path(csv_path).with_suffix('.svg')

labels = []
medians = []
mins = []
maxs = []
repeats = []

with open(csv_path) as f:
    r = csv.DictReader(f)
    for row in r:
        labels.append(row['label'])
        median_val = row.get('median_seconds', 'NA')
        value = median_val
        mins.append(float(row['min_seconds']) if row.get('min_seconds','NA') != 'NA' else math.nan)
        maxs.append(float(row['max_seconds']) if row.get('max_seconds','NA') != 'NA' else math.nan)
        medians.append(float(value) if value != 'NA' else math.nan)
        repeats.append(int(row.get('repeats',0)))

# Replace NaN with zeros for plotting positions but keep mask for errorbars
y = [0.0 if math.isnan(v) else v for v in medians]

# --- Wrap long labels ---
wrapped_labels = [textwrap.fill(label, width=10) for label in labels]

fig, ax = plt.subplots(figsize=(10, 5))
x = range(len(labels))
bars = ax.bar(x, y, color='C0')

for rect, val in zip(bars, y):
    ax.text(
        rect.get_x() + rect.get_width() / 2,   # X position (centered)
        rect.get_height() + 0.002,              # Y position (slightly above bar)
        f"{val:.3f}s",                          # Label text
        ha='center', va='bottom', fontsize=8, rotation=0
    )

ax.set_xticks(x)
ax.set_xticklabels(wrapped_labels, rotation=45, ha='right')
ax.set_ylabel('Median seconds')
ax.set_title('Complier flag comparison (N=401, 100 Iter., 6 Threads, 5 Run Avg)')
ax.grid(axis='y', alpha=0.3)

plt.tight_layout()

# Save both PNG and SVG
plt.savefig(out_png)
plt.savefig(out_svg)
print('Wrote', out_png, 'and', out_svg)
