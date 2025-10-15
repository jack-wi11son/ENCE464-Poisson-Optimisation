#!/bin/sh

# Compile first (optional)
make clean && make

status=0

if ./poisson -n 7 -i 300  | cmp reference/7.txt; then
    echo "n= 7 i=300 correct"
else
    echo "n= 7 i=300 failed!"
    status=1
fi

if ./poisson -n 7 -i 300 -t 6  | cmp reference/7.txt; then
    echo "n= 7 i=300 threads=6 correct"
else
    echo "n= 7 i=300 threads=6 failed!"
    status=1
fi

if ./poisson -n 15 -i 300  | cmp reference/15.txt; then
    echo "n=15 i=300 correct"
else
    echo "n=15 i=300 failed!"
    status=1
fi

if ./poisson -n 51 -i 300  | cmp reference/51.txt; then
    echo "n=51 i=300 correct"
else
    echo "n=51 i=300 failed!"
    status=1
fi

if ./poisson -n 51 -i 300 -t 6 | cmp reference/51.txt; then
    echo "n=51 i=300 threads=6 correct"
else
    echo "n=51 i=300 threads=6 failed!"
    status=1
fi

if ./poisson -n 51 -i 300 -t 12 | cmp reference/51.txt; then
    echo "n=51 i=300 threads=12 correct"
else
    echo "n=51 i=300 threads=12 failed!"
    status=1
fi

if ./poisson -n 51 -i 300 -t 20 | cmp reference/51.txt; then
    echo "n=51 i=300 threads=20 correct"
else
    echo "n=51 i=300 threads=20 failed!"
    status=1
fi

if ./poisson -n 7 -i 300 \
    -s reference/asymmetrical-source-coordinates.txt \
    | cmp reference/7-asym.txt; then
    echo "n=7 i=300 (asymmetrical source) correct"
else
    echo "n=7 i=300 (asymmetrical source) failed!"
    status=1
fi

./poisson -n 301 -i 100 -t 1 > run1_temp.txt
./poisson -n 301 -i 100 -t 6 > run2_temp.txt

if cmp -s run1_temp.txt run2_temp.txt; then
    echo "n=301 i=100 threads=1 vs threads=6 correct"
else
    echo "n=301 i=100 threads=1 vs threads=6 failed!"
    status=1
fi

rm run1_temp.txt run2_temp.txt

if [ "$status" -eq 0 ]; then
    echo "PASSED"
else 
    echo "FAILED"
fi

exit $status
