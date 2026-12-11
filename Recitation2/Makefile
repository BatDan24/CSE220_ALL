CC = gcc
CFLAGS = -Wall -Wextra -g

all: add square

add: add.c
	$(CC) $(CFLAGS) add.c -o add

square: square.c
	$(CC) $(CFLAGS) square.c -o square

clean:
	rm -f add square

.PHONY: all clean
