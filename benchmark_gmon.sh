#!/bin/bash

# Compile first (optional)
make clean && make

# Configs
Ns=(801)
ITERS=(100)
THREADS=(1 2 4 6 8 10 12 14)

# Output file
OUTFILE="results_csv.txt"
NICE_OUTFILE="results.txt"
echo "N,Iterations,Threads,Runtime(s)" > "$OUTFILE"
echo -e "Size(n)\t\tIter\tThreads\tTotal Time(s)" > "$NICE_OUTFILE"

# Loop over combinations
for n in "${Ns[@]}"; do
  for it in "${ITERS[@]}"; do
    for t in "${THREADS[@]}"; do
      echo "Running n=$n, i=$it, t=$t"

      # Run your program and measure time
      START=$(date +%s.%N)
      ./poisson -n "$n" -i "$it" -t "$t" > /dev/null
      #taskset -c 0-11 
      #taskset -c 0-5 ./poisson -n 101 -i 500 -t 6 > /dev/null
      END=$(date +%s.%N)

      # Compute runtime
      RUNTIME=$(echo "$END - $START" | bc)

      
      echo -e "\t$n\t\t$it\t\t$t\t\t$RUNTIME\n" | tee -a "$NICE_OUTFILE"

      gprof poisson gmon.out | awk '
        /Flat profile:/ {in_section=1; next}
        /Call graph/ {in_section=0}
        in_section && NR>5 {
            # Columns: % time = $1, self = $3, name = $7 (usually)
            if ($1 ~ /^[0-9]/) print $1, $3, $NF
        }
        ' | tee -a "$NICE_OUTFILE"

      echo "" | tee -a "$NICE_OUTFILE"

      echo "$n,  $it,  $t,  $RUNTIME" | tee -a "$OUTFILE"
    done
  done
done

echo "✅ Benchmark complete! Results saved to $OUTFILE and $NICE_OUTFILE"



