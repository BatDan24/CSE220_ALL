#
# Convenience Makefile for CSE 220 Disconnect Four (BOARD_GAME_HW).
# The real build is CMake.
#
BLDD := build
JOBS ?= $(shell nproc 2>/dev/null || echo 4)

.PHONY: all build run test clean help

all: build

build:
	cmake -S . -B $(BLDD) -DIMPL_DIR=src
	cmake --build $(BLDD) -j $(JOBS)

# Usage: make run ARGS="5 6 xxx-o---x--x-oo--x-oo-x---x--x"
ARGS ?= 5 6 xxx-o---x--x-oo--x-oo-x---x--x
run: build
	./$(BLDD)/hw1_game $(ARGS)

test: build
	./$(BLDD)/run_all_tests

help:
	@echo "Targets:"
	@echo "  make / make build     Configure and build everything against src/"
	@echo "  make run ARGS=\"R C S\" Run build/hw1_game on an R x C board with starting state S"
	@echo "  make test             Run the sample tests"
	@echo "  make clean            Remove build/ and test output"

clean:
	rm -rf $(BLDD) tests/output
