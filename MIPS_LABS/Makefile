#
# Makefile for CSE 220 MIPS Labs (MIPS_LABS). Requires Java.
#
MARS := java -jar tools/MarsFall2020.jar

.PHONY: all test run mars help

all: help

# make test                  -> every test
# make test T=collatz_6      -> one test
test:
	./tests/run_tests.sh src $(T)

run:
	$(MARS) --noGui src/$(T)

mars:
	$(MARS) &

help:
	@echo "Targets:"
	@echo "  make test             Run every test against src/"
	@echo "  make test T=<name>    Run one test, e.g. make test T=collatz_6"
	@echo "  make run T=<name>     Run a program in mars"
	@echo "  make mars             Open the MARS GUI"
