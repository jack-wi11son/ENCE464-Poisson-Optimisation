#!/usr/bin/env bash
# Sweep compiler flags and time ./poisson; write a CSV you can plot.
set -Eeuo pipefail

# -------- params (override on CLI like: N=401 IT=100 REPEAT=3 OUT=results ./run_flag_matrix.sh) -----
N=${N:-401}
IT=${IT:-100}
REPEAT=${REPEAT:-5}
OUT=${OUT:-results}
PIN=${PIN:-0}              # 1 to pin to 0..T-1 cores; 0 = no pinning
T=${T:-6}                  # threads to use at runtime

mkdir -p "$OUT"

# -------- flag matrix you want to compare -----------------------------------------------------------
# Each entry is: label|extra_cflags
MATRIX=(
  # --- Baseline Optimization Levels ---
  "Standard|-Wall -pthread"
  "O0|-O0 -march=native -Wall -pthread"
  "O1|-O1 -march=native -Wall -pthread"
  "O2|-O2 -march=native -Wall -pthread"
  "O3|-O3 -march=native -Wall -pthread"
  "Ofast|-Ofast -march=native -Wall -pthread"

  # --- Variants of O3 for specific optimization behavior ---
  "O3-unroll|-O3 -funroll-loops -march=native -Wall -pthread"
  "O3-no-unroll|-O3 -fno-unroll-loops -march=native -Wall -pthread"
  "O3-vectorize|-O3 -ftree-vectorize -march=native -Wall -pthread"
  "O3-no-vectorize|-O3 -fno-tree-vectorize -march=native -Wall -pthread"

  # --- Floating-point and math-related tweaks ---
  "O3-strict-math|-O3 -fno-fast-math -march=native -Wall -pthread"
  "Ofast-fastmath|-Ofast -ffast-math -march=native -Wall -pthread"
  "O3-safe-math|-O3 -fno-finite-math-only -march=native -Wall -pthread"
)
# -------- helpers -----------------------------------------------------------------------------------
have() { command -v "$1" >/dev/null 2>&1; }

time_one() {
  # prints seconds (float) for one run; returns non-zero if the run fails
  local cmd=(./poisson -n "$N" -i "$IT" -t "$T")
  if [[ "$PIN" == "1" ]] && have taskset; then
    local mask="0-$(($T-1))"
    cmd=(taskset -c "$mask" "${cmd[@]}")
  fi
  /usr/bin/time -f "%e" "${cmd[@]}" >/dev/null 2> .__time.txt
  cat .__time.txt
}

build_with() {
  local label="$1" ; local extra="$2"
  echo "[BUILD] $label  CFLAGS='$extra'"
  make clean >/dev/null 2>&1 || true
  if ! make -j CFLAGS="$extra" >/dev/null; then
    echo "[WARN] build failed for $label"
    return 1
  fi
}

# -------- main --------------------------------------------------------------------------------------
CSV="$OUT/flag_matrix_N${N}_it${IT}_T${T}.csv"
TMP="$OUT/.flag_matrix_tmp.jsonl"
: > "$TMP"

echo "[INFO] N=$N  it=$IT  T=$T  repeats=$REPEAT  pin=$PIN"
echo "[INFO] Output: $CSV"

for entry in "${MATRIX[@]}"; do
  label="${entry%%|*}"
  flags="${entry#*|}"
  printf "[FLAGS] %s: %s\n" "$label" "$flags"

  if ! build_with "$label" "$flags"; then
    # record as NA
    printf '{"label":"%s","flags":"%s","ok":false}\n' "$label" "$flags" >> "$TMP"
    continue
  fi

  times=()
  ok=1
  for r in $(seq 1 "$REPEAT"); do
    t=$(time_one || true)
    if [[ -z "$t" ]]; then ok=0; break; fi
    times+=("$t")
    echo "  [$label] run $r/${REPEAT}: ${t}s"
  done

  if [[ $ok -eq 0 ]]; then
    printf '{"label":"%s","flags":"%s","ok":false}\n' "$label" "$flags" >> "$TMP"
  else
    # write JSONL with times array
    printf '{"label":"%s","flags":"%s","ok":true,"times":[' "$label" "$flags" >> "$TMP"
    for i in "${!times[@]}"; do
      [[ $i -gt 0 ]] && printf ',' >> "$TMP"
      printf '%s' "${times[$i]}" >> "$TMP"
    done
    printf ']}\n' >> "$TMP"
  fi
done

# -------- convert to CSV in a tiny Python block (fix: import os!) -----------------------------------
python3 - "$CSV" "$TMP" "$N" "$IT" "$T" "$PIN" <<'PY'
import sys, json, statistics, csv, os, datetime
csv_path, tmp_path, N, IT, T, PIN = sys.argv[1:7]
N=int(N); IT=int(IT); T=int(T); PIN=int(PIN)

rows=[]
with open(tmp_path) as f:
    for line in f:
        if not line.strip(): continue
        rec=json.loads(line)
        if not rec.get("ok"): 
            rows.append({
                "label":rec["label"],
                "flags":rec["flags"],
                "median_seconds":"NA",
                "min_seconds":"NA",
                "max_seconds":"NA",
                "repeats":0
            })
            continue
        ts = list(map(float, rec["times"]))
        rows.append({
            "label":rec["label"],
            "flags":rec["flags"],
            "median_seconds": f"{statistics.median(ts):.6f}",
            "min_seconds":    f"{min(ts):.6f}",
            "max_seconds":    f"{max(ts):.6f}",
            "repeats": len(ts)
        })

os.makedirs(os.path.dirname(csv_path), exist_ok=True)
with open(csv_path, "w", newline="") as f:
    w=csv.writer(f)
    w.writerow(["label","flags","median_seconds","min_seconds","max_seconds","repeats","N","iterations","threads","pinned","date"])
    for r in rows:
        w.writerow([
            r["label"], r["flags"], r["median_seconds"], r["min_seconds"], r["max_seconds"], r["repeats"],
            N, IT, T, PIN, datetime.datetime.now().isoformat()
        ])
print(f"Wrote {csv_path}")
PY

echo "[DONE] Wrote $CSV"