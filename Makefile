CC = gcc
CFLAGS = -Wall -Wextra -std=c11

.PHONY: all run clean

all: process_creation output_program simple_program

process_creation: process_creation.c
	$(CC) $(CFLAGS) $< -o $@

file1.o: file1.c
	$(CC) $(CFLAGS) -c $< -o $@

file2.o: file2.c
	$(CC) $(CFLAGS) -c $< -o $@

output_program: file1.o file2.o
	$(CC) $(CFLAGS) $^ -o $@

simple_program: simple_program.c
	$(CC) $(CFLAGS) $< -o $@

run: all
	./process_creation
	./output_program
	./simple_program

clean:
	rm -f process_creation output_program simple_program file1.o file2.o
