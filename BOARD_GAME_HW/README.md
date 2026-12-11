# CSE 220 Homework 1: Disconnect Four

CSE 220: Systems Fundamentals I  
Stony Brook University  
Homework Assignment 1  

## Updates to this Document

* None yet!

## Learning Outcomes

By the end of this assignment you should be able to:

* Implement simple functions in C.
* Implement basic algorithms for processing 2D arrays in C.

## Disconnect Four

You will implement the solitaire puzzle game known as [Disconnect Four](https://mzrg.com/js/disconnect_four.html). Read the rules at the linked web page and try a few easy and medium boards to see how it can be solved. In short: fill every empty cell with an `x` or an `o` so that the board never contains four of the same piece in a row, column, or diagonal. Your implementation must be able to handle grids as small as 4x4 and as large as 20x20. Rectangular (non-square) boards also must be supported.

Write `initialize_board`, `solve`, and `generate_medium` (and any helper functions) in `src/hw1.c`, and the interactive game in `src/hw1_game.c`.

## Part 1: Complete the Implementation of Interactive Disconnect Four

Your implementation must take input from standard input (e.g., using `scanf`) and display all output to standard output (e.g., using `printf`). To facilitate automated grading, input and output must be formatted exactly as given below.

### Requirement 1A. main() Function in hw1_game.c

A `main` function has been provided in `src/hw1_game.c` that you can change and use to test your work. The game’s starting state, which includes the number of rows in the board, number of columns in the board, and pieces of the board, will be provided as command-line arguments. These can be acquired, respectively, from `argv[1]`, `argv[2]` and `argv[3]`. Use `strtoul` to convert `argv[1]` and `argv[2]` to integers:

```c
int num_rows = (int)strtoul(argv[1], NULL, 10);
```

`argv[3]` provides the starting state as a single string. For example, for the board shown below:

```
x x x - o -
- x x o - x
- - - - - -
- - - x - o
x o x o - o
```

`argv[1]` would be `5`, `argv[2]` would be `6`, and `argv[3]` would be `"xxx-o--xxo-x---------x-oxoxo-o"`.

Assert statements are used to detect unexpected errors and states in a C program. We use the line `assert(argc == 4);` to verify that the number of command-line arguments is exactly what we are expecting. `argv[0]` is the name of the program itself, therefore we expect 4 values: the program name and 3 input parameters.

### Requirement 1B. Implement the Function initialize_board

```c
void initialize_board(const char *initial_state, int num_rows, int num_cols)
```

The board game is represented using the global `board[][]` array, but the board can be as large as 20x20. Therefore, it is declared in `include/hw1.h` as `char board[MAX_ROWS][MAX_COLS]`, where `MAX_ROWS` and `MAX_COLS` are both 20. `initial_state` provides the starting state as a single, row-major ordered string. The arguments `num_rows` and `num_cols` provide the subset of the `board[][]` array used. For the example board above, `num_rows` would be 5, `num_cols` would be 6, and `initial_state` would be `"xxx-o--xxo-x---------x-oxoxo-o"`.

When initializing the game board, do not modify any characters in `board[][]` that lie outside of the bounds. For the example board above, only the 30 characters in rows 0 through 4 and columns 0 through 5 would be modified.

### Requirement 1C. Print the State of the Game

* The state of the game must be displayed as follows. This example is a board with 5 rows and 5 columns, printed one row per line:

```
x x x - o
- x x o -
- - - - -
- - - x -
x o x o -
```

* Each symbol must be immediately followed by a space and a new line must be printed (with no additional spaces) for each new row.
* The upper-left corner is `board[0][0]` and the lower-right corner is `board[num_rows-1][num_cols-1]`.

### Requirement 1D. Print the Prompts (Piece, Then Row, Then Column)

* A prompt message must be formatted exactly as follows (note the space at the end). For a board with 9 rows and 7 columns:

```
Choose a piece (x or o) or q to quit: 
Choose a row (0-8): 
Choose a column (0-6): 
```

* Do not print a newline character at the end of the message, only the space character.
* Read the piece with `scanf(" %c", &choice);`. The space before `%c` skips any whitespace, including the newline left behind by the previous `scanf`.
* If the player chooses `q`, the program exits with status 0.
* After the player has picked three valid selections, check for errors or a winning board.
* If neither condition is met, print the board and request new input.

### Requirement 1E. Print an Error Message for Invalid Piece, Row and/or Column

* If the user attempts to choose an invalid value, print the corresponding message to request a new selection:

```
Invalid choice. Choose a piece (x or o) or q to quit: 
Invalid choice. Choose a row (0-8): 
Invalid choice. Choose a column (0-6): 
```

* Do not print a newline character at the end of the message, only the space character.
* After the player has picked three valid selections, check for errors or a winning board.
* If neither condition is met, print the board and request new input.

### Requirement 1F. Print an Error Message for Invalid Cell Choice

* If the cell selected already has a token, print the following:

```
Invalid choice. That space is already occupied.
```

* Print a newline character at the end of the message.
* Then print the current board state and request new input.

### Requirement 1G. Print an Error Message for Attempting to Create a Four-in-a-Row

* If placing the piece in the cell selected would create a 4-in-a-row (horizontally, vertically, or diagonally), do not place it, and print the following:

```
Invalid choice. You have created 4-in-a-row.
```

* Print a newline character at the end of the message.
* Then print the current board state and request new input.

### Requirement 1H. Print the Winning Message

* When the last empty cell is filled, print the winning message:

```
Congratulations, you have filled the board with no 4-in-a-rows!
```

* Print a newline character at the end of the message.
* Then print the winning board and exit with status 0.

### Sample Gameplay

The program was started with `./build/hw1_game 5 6 xxx-o---x--x-oo--x-oo-x---x--x`. The transcript below shows everything printed by the program, with the player’s input at the end of each prompt line. In this game the player first enters an invalid piece (`s`), an invalid row (`5`) and two invalid columns (`7` and `-4`) before placing an x at row 1, column 3. Next, an x at row 0, column 3 is rejected because it would make four x pieces in a row, and an o is placed there instead.

```
x x x - o - 
- - x - - x 
- o o - - x 
- o o - x - 
- - x - - x 
Choose a piece (x or o) or q to quit: s
Invalid choice. Choose a piece (x or o) or q to quit: x
Choose a row (0-4): 5
Invalid choice. Choose a row (0-4): 1
Choose a column (0-5): 7
Invalid choice. Choose a column (0-5): -4
Invalid choice. Choose a column (0-5): 3
x x x - o - 
- - x x - x 
- o o - - x 
- o o - x - 
- - x - - x 
Choose a piece (x or o) or q to quit: x
Choose a row (0-4): 0
Choose a column (0-5): 3
Invalid choice. You have created 4-in-a-row.
x x x - o - 
- - x x - x 
- o o - - x 
- o o - x - 
- - x - - x 
Choose a piece (x or o) or q to quit: o
Choose a row (0-4): 0
Choose a column (0-5): 3
x x x o o - 
- - x x - x 
- o o - - x 
- o o - x - 
- - x - - x 
```

The game continues in the same way until the last empty cell is filled. Placing an x at row 1, column 1 fills the board, so the program prints the winning message and the final board:

```
Choose a piece (x or o) or q to quit: x
Choose a row (0-4): 1
Choose a column (0-5): 1
Congratulations, you have filled the board with no 4-in-a-rows!
x x x o o x 
o x x x o x 
x o o o x x 
x o o o x o 
o x x x o x 
```

## Part 2: Implement a Disconnect Four Solver

There is a very simple heuristic we can use to solve easy-difficulty and medium-difficulty boards, namely, if the placement of an X piece in an empty cell would create a four-in-a-row, then an O must go in that cell. (Conversely, if the placement of an O piece in an empty cell would create a four-in-a-row, then an X must go in that cell.) A few examples are shown below. Cells marked with a `?` are empty cells where the placement of an O piece is forced. Rows and columns are numbered from 0, starting at the upper-left corner.

Example 1: a board with 4 rows and 8 columns. The forced cell is row 1, column 3. Row 1 already has x pieces in columns 2, 4 and 5, so an x in column 3 would make four in a row horizontally.

```
- - - - - o - -
- - x ? x x - -
- o - - - - - -
- - - - - o - -
```

Example 2: a board with 6 rows and 7 columns. The forced cell is row 4, column 5. There are x pieces at row 1 column 2, row 2 column 3 and row 3 column 4, so an x at row 4 column 5 would complete a diagonal of four.

```
- o - - - - o
- - x - - - -
- - - x - - -
- o - - x - -
- - - - - ? -
- - - - - - -
```

Example 3: a board with 7 rows and 6 columns. The forced cell is row 0, column 1. Column 1 already has x pieces in rows 1, 2 and 3, so an x in row 0 would make four in a row vertically.

```
- ? - - - -
- x - - - -
- x - o - -
- x - o - -
o o - - - -
- x - - - -
- - - - - -
```

Keep applying the heuristic until it can place no more pieces. If an empty cell is reached where neither an X nor an O can be placed without creating a four-in-a-row, the board has no solution.

### Implement the Function solve

```c
int solve(const char *initial_state, int num_rows, int num_cols,
          int *num_x, int *num_o)
```

The `solve` function takes a *pointer* to a null-terminated string that describes the board in *row-major order*. This means that the first row of the board is given first, followed by the second row, etc. (The alternative, *column-major order*, provides the elements of a 2D table one column at a time.) The arguments `num_rows` and `num_cols` provide the number of rows and columns in the game board. The purpose of the `solve` function is to initialize the global `board` array with the contents of `initial_state` and then attempt to find a solution to the Disconnect Four game on that board. As with `initialize_board`, do not modify any characters in `board[][]` outside of the `num_rows` x `num_cols` area.

Possible return values of the function include (see `include/hw1.h`):

* `FOUND_SOLUTION` (1) if a solution was found
* `HEURISTICS_FAILED` (0) if a solution could not be found using the heuristic (because `-` values still remain)
* `INITIAL_BOARD_FOUR_IN_A_ROW` (-1) if the provided board contains a four-in-a-row (or column or diagonal)
* `INITIAL_BOARD_INVALID_CHARACTERS` (-2) if the provided board contains a character other than `x`, `o`, or `-`
* `INITIAL_BOARD_NO_SOLUTION` (-3) if a solution could not be found using the heuristic (because a 4-in-a-row is forced)

If a board contains both a four-in-a-row/column/diagonal and an invalid character, return `INITIAL_BOARD_INVALID_CHARACTERS`.

Before returning with a return code of `FOUND_SOLUTION` or `HEURISTICS_FAILED`, the function assigns the final number of X pieces to `num_x` and the final number of O pieces to `num_o`, and leaves the final board in `board[][]`. For other return codes, the values of `num_x` and `num_o` are undefined.

## Part 3: Generate Medium-level Boards

A “medium” or “easy” difficulty board is a board that can be solved using only the heuristic listed in Part 2. The difference between “easy” and “medium” boards is that medium boards have the minimum number of x and o values. This means that if any of the x or o tokens were replaced with `-` tokens, then the heuristic would fail.

The easiest way to generate a medium difficulty board is to begin with a completed board and then remove tokens one by one. This involves running the `solve` function multiple times on modified versions of your solved board, either by replacing existing tokens with the opposite value (x becomes o, and o becomes x), or removing (`-`) the tokens entirely. Your function will need to make decisions based on what the `solve` function returns. The difficult portion of this assignment is deciding what logic you need to make those decisions.

### Implement the Function generate_medium

```c
char *generate_medium(const char *final_state, int num_rows, int num_cols)
```

The `generate_medium` function takes in a *pointer* to a null-terminated string that describes the solved board in *row-major order* and returns a *pointer* to a null-terminated string that describes the medium difficulty unsolved board in *row-major order*. If `final_state` is not a valid solved board (`solve` does not return `FOUND_SOLUTION` for it), return `NULL`.

Keep in mind that you will need the `solve` function to implement the `generate_medium` function, but `solve` will modify the `board` global variable. This means you must declare a new variable that is the same size and type as `board` but will not be touched when you run `solve`. You must also make sure to convert this new 2D array into a string so that it can be returned. Return a pointer to a global (or `static`) character array rather than memory from `malloc`: the caller does not free the returned string.

The board you return must:

1. agree with `final_state` in every cell that is not `-`,
2. be solved by `solve` into exactly `final_state`, and
3. be medium difficulty: replacing any remaining x or o with `-` makes `solve` fail.

Hint: Think about how you want the output board to evolve. You want to replace as many tokens as possible with `-`, but you still want `solve` to work. Also you want to guarantee that the output of `generate_medium` can only be solved to be `final_state`, so if there is ambiguity about whether a token should be x or o then it must be set in the returned string.

## Building and Running Your Code

1. **Build the code:** `make` (this configures and builds with CMake). The code is compiled with `-Werror`, so every warning is an error.
2. **Run Game:** `./build/hw1_game <rows> <columns> <board>`, for example `./build/hw1_game 5 6 xxx-o---x--x-oo--x-oo-x---x--x`. `make run` runs this example; use `make run ARGS="..."` for your own board.
3. **Run Solver:** `./build/hw1_solver` runs `src/hw1_solver.c`, which you are welcome to edit as you please.
4. **Run Generator:** `./build/hw1_generator` runs `src/hw1_generator.c`, which you are welcome to edit as you please.
5. **Run Sample Tests:** `make test` runs `./build/run_all_tests`. To run one suite or test, use a filter, for example: `./build/run_all_tests --gtest_filter='solver_tests.*'`. Run tests from the project directory.
6. **Clean:** `make clean`

## Testing & Grading Notes

* A small set of sample tests is in the `tests` directory, covering all three parts: `initialize_board_tests` and `game_tests` (Part 1), `solver_tests` (Part 2) and `generate_medium_tests` (Part 3). They use small, easy boards. CodeGrade runs more and harder tests, so passing every sample test does not guarantee full credit. Add your own boards to `src/hw1_solver.c` and `src/hw1_generator.c` too.
* The game tests run `./build/hw1_game` with the arguments in `tests/game/<test>.args` and the input in `tests/game/<test>.in`, then compare its output with `tests/game/<test>.out`. Your output is saved in `tests/output/` so you can compare the two with `diff`.
* It is useful and good practice to create helper functions as you are working on the assignment. `src/hw1.c` and `src/hw1_game.c` will be copied from your GitHub repository for grading. Make sure all of your code for the entire assignment is contained in these two files, and do not modify `include/hw1.h`.
* Remember to regularly use git to commit and push your work to GitHub. This action will simultaneously submit your work to CodeGrade, where you can see the outcome of additional testing and see your current score on the assignment.
* Your code will be checked both for computational correctness and for correct use of memory via [AddressSanitizer (ASAN)](https://github.com/google/sanitizers/wiki/AddressSanitizer). `./build/hw1_game_asan` is the game built with ASAN, so you can check it yourself. Credit will be awarded for a successful ASAN test only when most of the computational tests pass.
* Any evidence of hard-coding test case input or output will automatically result in a score of zero for the assignment. This kind of behavior is borderline academic dishonesty and will likely be referred to the University’s Academic Judiciary.

## Generative AI

Generative AI may not be used to complete this assignment. Evidence of its use will be treated as evidence of academic dishonesty and will be prosecuted as such through the University’s Academic Judiciary.

## Academic Honesty Policy

Academic honesty is taken very seriously in this course. By submitting your work for grading you indicate your understanding of, and agreement with, the following Academic Honesty Statement:

1. I understand that representing another person’s work as my own is academically dishonest.
2. I understand that copying, even with modifications, a solution from another source (such as the web or another person) as a part of my answer constitutes plagiarism.
3. I understand that sharing parts of my homework solutions (text write-up, schematics, code, electronic or hard-copy) is academic dishonesty and helps others plagiarize my work.
4. I understand that protecting my work from possible plagiarism is my responsibility. I understand the importance of saving my work such that it is visible only to me.
5. I understand that passing information that is relevant to a homework/exam to others in the course (either in lecture or even in the future!) for their private use constitutes academic dishonesty. I will only discuss material that I am willing to openly post on the discussion board.
6. I understand that academic dishonesty is treated very seriously in this course. I understand that the instructor will report any incident of academic dishonesty to the University’s Academic Judiciary.
7. I understand that the penalty for academic dishonesty might not be immediately administered. For instance, cheating on a homework assignment may be discovered and penalized after the grades for that homework have been recorded.
8. I understand that buying or paying another entity for any code, partial or in its entirety, and submitting it as my own work is considered academic dishonesty.
9. I understand that there are no extenuating circumstances for academic dishonesty.
