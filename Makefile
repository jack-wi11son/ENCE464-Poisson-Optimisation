all: poisson

# -g outputs debugging information
# -Wall enables all warnings
# -pthread configures threading

# normal flags + lil optimisation
CFLAGS = -g -pg -Wall -pthread -O3 -march=native -funroll-loops
LDFLAGS = -pthread

# optimised flags
CFLAGS = -O3 -march=native -fno-finite-math-only -ftree-vectorize -funroll-loops -fopt-info-vec-optimized -fopt-info-vec-missed 
LDFLAGS = -pthread

poisson: main.o poisson.o
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

poisson.o: poisson.c

main.o: main.c

.PHONY: disassembly
disassembly: poisson.s

poisson.s: poisson
	objdump -S --disassemble $< > $@

.PHONY: test
test: poisson
	./test.sh

.PHONY: clean
clean:
	rm -f poisson *.o *.s gmon.out 

.PHONY: run
run: clean all
	./test.sh
	./poisson -n 101 -i 1000 -t 20
	gprof poisson gmon.out > profile.txt