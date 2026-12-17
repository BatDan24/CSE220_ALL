#
# Student makefile for CSE 220 Packets (PACKET_HW)
#   Parts 1-3: packet functions in src/packets.c (GoogleTest + output diffs)
#
CC := gcc
CXX := g++
SRCD := src
TSTD := tests
BLDD := build
INCD := include

WARN := -Wall -Wextra -Wshadow -Wpedantic -Wdouble-promotion -Wformat=2 -Wundef -Werror -Wcast-align=strict
CFLAGS := -std=c11 -g $(WARN) -I $(INCD)
CXXFLAGS := -std=c++17 -g $(WARN) -I $(INCD) -I $(TSTD)/packets/include
GTEST_LIBS := -lgtest -lgtest_main -pthread -lm

PUBLIC_SUITES := build_packets_tests create_arrays_tests
PRINT_CASES := 0 1 2 3 4

.PHONY: all setup clean help test test-packets

all: setup $(BLDD)/packets_main

setup: $(BLDD)
$(BLDD):
	mkdir -p $@

$(BLDD)/packets.o: $(SRCD)/packets.c $(INCD)/packets.h | $(BLDD)
	$(CC) $(CFLAGS) -c -o $@ $<

$(BLDD)/print_packet_tests: $(TSTD)/packets/print_packet_tests.c $(BLDD)/packets.o
	$(CC) $(CFLAGS) -o $@ $^ -lm

$(BLDD)/%_tests: $(TSTD)/packets/%_tests.cpp $(BLDD)/packets.o
	$(CXX) $(CXXFLAGS) -o $@ $^ $(GTEST_LIBS)

$(BLDD)/packets_main: $(SRCD)/packets_main.c $(BLDD)/packets.o
	$(CC) $(CFLAGS) -o $@ $^ -lm

define RUN_PACKET_TESTS
	@status=0; \
	for i in $(PRINT_CASES); do \
		if ./$(BLDD)/print_packet_tests $$i | cmp -s - $(TSTD)/packets/expected/print_$$i.txt; then \
			echo "PASS print_packet $$i"; \
		else \
			echo "FAIL print_packet $$i (compare with $(TSTD)/packets/expected/print_$$i.txt)"; status=1; \
		fi; \
	done; \
	for t in $(1); do \
		./$(BLDD)/$$t || status=1; \
	done; \
	exit $$status
endef

test-packets: $(BLDD)/print_packet_tests $(PUBLIC_SUITES:%=$(BLDD)/%)
	$(call RUN_PACKET_TESTS,$(PUBLIC_SUITES))

test: test-packets

help:
	@echo "Targets:"
	@echo "  make / make all     Build build/packets_main"
	@echo "  make test           Run Parts 1-3 (packet) tests"
	@echo "  make test-packets   Same as make test"
	@echo "  make clean          Remove build artifacts"

clean:
	rm -rf $(BLDD)
	rm -f *.o *~
