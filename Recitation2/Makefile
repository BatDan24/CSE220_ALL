CC = gcc
CFLAGS = -Wall -Wextra -g

all: add square debug2

add: add.c
	$(CC) $(CFLAGS) add.c -o add

debug2: debug2.c
	$(CC) $(CFLAGS) debug2.c -g -o debug2

square: square.c
	$(CC) $(CFLAGS) square.c -o square

clean:
	rm -f add square

.PHONY: all clean
