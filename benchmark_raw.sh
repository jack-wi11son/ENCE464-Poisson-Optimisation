#!/bin/bash

# Compile first (optional)
make clean && make

# Configs
Ns=(301)
ITERS=(100)
THREADS=(1 2 4 6 8 10 12 14 18 20 40 60 80)

# Output file
OUTFILE="results.txt"
echo "N,Iterations,Threads,Runtime(s),Block size" > "$OUTFILE"
b=48
# Loop over combinations
for n in "${Ns[@]}"; do
  for it in "${ITERS[@]}"; do
    for t in "${THREADS[@]}"; do
      echo "Running n=$n, i=$it, t=$t, b=$b"

      # Run your program and measure time
      START=$(date +%s.%N)
      taskset -c 0-19 ./poisson -n "$n" -i "$it" -t "$t" > /dev/null
      END=$(date +%s.%N)

      # Compute runtime
      RUNTIME=$(echo "$END - $START" | bc)
      echo "$n,  $it,  $t,  $RUNTIME, $b" | tee -a "$OUTFILE"
    done
  done
done

echo "✅ Benchmark complete! Results saved to $OUTFILE"
