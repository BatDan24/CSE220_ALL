#include <stdio.h>
#include <stdlib.h>
#include <assert.h>

#include "hw1.h"

int main(int argc, char **argv) {
    assert(argc == 4);
    int num_rows = (int)strtoul(argv[1], NULL, 10);
    int num_cols = (int)strtoul(argv[2], NULL, 10);
    initialize_board(argv[3], num_rows, num_cols);

    // Print the board, then prompt for moves until the player quits or fills the board.
    // Read the piece with scanf(" %c", &choice); the space before %c skips any whitespace.

    return 0;
}
