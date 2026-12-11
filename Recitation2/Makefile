CC = gcc
CFLAGS = -Wall -Wextra -g

all: add square debug2 count_chars count_chars_ndebug

add: add.c
	$(CC) $(CFLAGS) add.c -o add

debug2: debug2.c
	$(CC) $(CFLAGS) debug2.c -g -o debug2

square: square.c
	$(CC) $(CFLAGS) square.c -o square

count_chars: count_chars.c
	$(CC) $(CFLAGS) count_chars.c -o count_chars

# Same program with every assert compiled out, as a grader might build it
count_chars_ndebug: count_chars.c
	$(CC) $(CFLAGS) -DNDEBUG count_chars.c -o count_chars_ndebug

clean:
	rm -f add square debug2 count_chars count_chars_ndebug

.PHONY: all clean
