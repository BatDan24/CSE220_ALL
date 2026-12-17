# CSE 220 Homework: The AFLENT Protocol

CSE 220: Systems Fundamentals I  
Stony Brook University

## Updates to this Document

- None yet!

## Learning Outcomes

1. Use bit-level operations to pack and unpack multi-bit fields.
2. Perform byte-level computations, including endianness conversions.
3. Traverse and manipulate an array of bytes.
4. Allocate and assemble arrays on the heap.

## Assignment Overview

This assignment has three parts. Use masking and shifting to print, build, and reassemble the packets of a small network protocol in `src/packets.c`.

Only `src/packets.c` will be graded. Do not modify any other file.

## The AFLENT Protocol

You will be working with a fictional, poorly-designed network protocol called AFLENT. The protocol is intended for transmitting arrays of 32-bit data between two different devices. An array can be split into several fragments by the sender and then recombined at the destination. Packets might arrive out of order at the destination. An AFLENT packet consists of a 3-byte **header** with the fields shown below, plus the **payload** (the actual integers of the array). All bytes are unsigned characters.

The header packs its fields into 24 bits, most significant bit first. In `packet[0]`, bits 7 through 2 hold Array Number bits 5 through 0, and bits 1 and 0 hold Fragment Number bits 4 and 3. In `packet[1]`, bits 7 through 5 hold Fragment Number bits 2 through 0, and bits 4 through 0 hold Length bits 9 through 5. In `packet[2]`, bits 7 through 3 hold Length bits 4 through 0, bit 2 is Encrypted, bit 1 is Endianness, and bit 0 is Last. The payload starts at `packet[3]`. In the table, each cell is one bit. A multi-bit field is named on its highest and lowest bits; the cells between them list only that field's bit index.


| Byte            | Bit 7            | Bit 6 | Bit 5    | Bit 4      | Bit 3      | Bit 2            | Bit 1    | Bit 0      |
| --------------- | ---------------- | ----- | -------- | ---------- | ---------- | ---------------- | -------- | ---------- |
| `packet[0]`     | Array Number [5] | [4]   | [3]      | [2]        | [1]        | Array Number [0] | Frag [4] | Frag [3]   |
| `packet[1]`     | Frag [2]         | [1]   | Frag [0] | Length [9] | [8]        | [7]              | [6]      | Length [5] |
| `packet[2]`     | Length [4]       | [3]   | [2]      | [1]        | Length [0] | Encrypt          | Endian   | Last       |
| `packet[3]` ... | Payload          |       |          |            |            |                  |          |            |


The 6 fields in an AFLENT header are:

1. **Array Number (A):** Up to 64 (2^6) arrays can be transferred at once.
2. **Fragment Number (F):** Each array can be sent across 32 (2^5) different fragments.
3. **Length (L):** The number of 32-bit integers contained in the payload of this packet.
4. **Encrypted (E):** Always 0 in this assignment.
5. **Endianness (N):** Whether each payload integer is stored Little-Endian (1) or Big-Endian (0).
6. **Last (T):** Whether this is the last (highest numbered) fragment of its array (1) or more fragments follow (0).



### AFLENT Example

Consider a packet with the following fields:

```
Array Number: 7
Fragment Number: 3
Length: 3
Encrypted: 0
Endianness: 0
Last: 1
Data: 845fed ffff668f 5888192 
```

(The data as signed ints: 8675309, -39281, 92832146.)

This packet is represented by the following bytes. The first line is the 3 header bytes, and each following line is one 4-byte payload integer, stored most significant byte first (big-endian):

```
0x1C 0x60 0x19              (header)
0x00 0x84 0x5f 0xed         (payload starts here)
0xff 0xff 0x66 0x8f
0x05 0x88 0x81 0x92
```

In binary, the header is `00011100 01100000 00011001`: array `000111`, fragment `00011`, length `0000000011`, encrypted `0`, endianness `0`, last `1`.

## Part 1: Print the Fields and Payload of an AFLENT Packet

```c
void print_packet(unsigned char packet[]);
```

The `print_packet` function is an exercise in parsing a packet and extracting the relevant fields from the header. Match the example above exactly:

- Print these lines, in order, with the decimal value and a newline: `Array Number`, `Fragment Number`, `Length`, `Encrypted`, `Endianness`, `Last`.
- Then print `Data:` followed by the payload integers in lowercase hexadecimal (`%x`), decoded using the packet's endianness. Print one space after `Data:` and one space after every value, including the last. Do not print a newline after the payload, and do not print leading zeros.
- Do not print any other output.
- You may not use `ntohl()` or similar built-in functions to perform any data conversions for you.



## Part 2: Create AFLENT Packets from an Array

```c
unsigned char* build_packets(int data[], int data_length, int max_fragment_size,
                             int endianness, int array_number);
```

The `build_packets` function takes an array of `data_length` integers and returns a pointer to the AFLENT packets that transmit it as array number `array_number` (0 through 63). Allocate the packets on the heap.

- `max_fragment_size` is the maximum payload size of a packet **in bytes** (always a multiple of 4). If `data_length * 4 > max_fragment_size`, you must break the data into multiple fragments. Every fragment except the last carries `max_fragment_size / 4` integers.
- Place the packets in order from fragment 0 to the largest numbered fragment. The last byte of payload from fragment N-1 is immediately followed by the first byte of header from fragment N. Only the last fragment has Last set to 1.
- Every packet uses the given `endianness`, and Encrypted is always 0. If `endianness` is 1, reverse the byte order of each integer: 92832146 (`0x05888192`) is stored as `0x92 0x81 0x88 0x05`. If `endianness` is 0, it is stored as `0x05 0x88 0x81 0x92`.



### build_packets Examples

`data[] = {0x12345678, 0xABCDEF01}`


| Call                              | Returned bytes                                                            |
| --------------------------------- | ------------------------------------------------------------------------- |
| `build_packets(data, 2, 8, 0, 3)` | `0x0C 0x00 0x11 0x12 0x34 0x56 0x78 0xAB 0xCD 0xEF 0x01`                  |
| `build_packets(data, 2, 8, 1, 4)` | `0x10 0x00 0x13 0x78 0x56 0x34 0x12 0x01 0xEF 0xCD 0xAB`                  |
| `build_packets(data, 2, 4, 0, 3)` | `0x0C 0x00 0x08 0x12 0x34 0x56 0x78` `0x0C 0x20 0x09 0xAB 0xCD 0xEF 0x01` |


The third call produces two packets: fragment 0 (Last = 0) and fragment 1 (Last = 1), each with one integer.

## Part 3: Construct the Arrays Specified in a Set of AFLENT Packets

```c
int** create_arrays(unsigned char packets[], int array_count, int *array_lengths);
```

This function takes in a sequence of AFLENT packets that describe arrays 0 through `array_count-1`, and returns an array of integer arrays containing the payloads from these packets correctly assembled and ordered.

- Allocate an array of `array_count` int pointers. Then allocate space for each array, either by reading through the packets to count how many ints each array needs, or by using `realloc` whenever you encounter another fragment.
- Store each array's length (in ints) in `array_lengths[i]`. You may assume `array_lengths` has `array_count` elements.
- Both the arrays and the fragments can arrive out of order, so you may need to think of a way to handle that. Running over the input multiple times is an easy solution if you can't think of anything more clever.
- Decode each payload using the endianness flag in its header.
- Stop as soon as every array is complete (you have seen every fragment up to and including the Last fragment of each array). Do not read past that point.



### create_arrays Example

```
packets = {0x00, 0x20, 0x09, 0x12, 0x34, 0x56, 0x78,     array 0, fragment 1, last
           0x04, 0x00, 0x0B, 0xAB, 0xCD, 0xEF, 0x01,     array 1, fragment 0, last, little-endian
           0x00, 0x00, 0x08, 0x12, 0x34, 0x56, 0x78}     array 0, fragment 0
array_count = 2
```

Returns `{{0x12345678, 0x12345678}, {0x01EFCDAB}}` and sets `array_lengths` to `{2, 1}`. No other memory is allocated for the return value.

## Building and Running Your Code

1. **Build the code:** `make`
2. **Run all tests:** `make test` (or `make test-packets`).
3. **Run Main:** `./build/packets_main` runs `src/packets_main.c`, which you are welcome to edit as you please. It is not graded.

The packet code is compiled with `-Werror`, so every warning is treated as an error.

## Testing & Grading Notes

- A set of test cases has been provided to you. The Part 1 tests compare your output to the files in `tests/packets/expected/`. Additional hidden tests will be run on CodeGrade.
- It is useful and good practice to create helper functions in `src/packets.c` as you are working on the assignment.
- During grading, only your `src/packets.c` file will be copied into the grading framework’s directory for processing. Make sure all of your code is self-contained in that file.
- Remember to regularly use git to commit and push your work to GitHub. This action will simultaneously submit your work to CodeGrade, where you can see the outcome of additional testing and see your current score on the assignment.
- Your code will be checked both for computational correctness and for correct use of memory via ASAN. Credit will be awarded for a successful ASAN test only when most of the computational tests pass.
- Any evidence of hard-coding test case input or output will automatically result in a score of zero for the assignment. This kind of behavior is borderline academic dishonesty and will likely be referred to the University’s Academic Judiciary.



## Generative AI

Generative AI may not be used to complete this assignment. Evidence of its use will be treated as evidence of academic dishonesty and will be prosecuted as such through the University’s Academic Judiciary.

## Academic Honesty Policy

Academic honesty is taken very seriously in this course. By submitting your work for grading you indicate your understanding of, and agreement with, the following Academic Honesty Statement:

1. I understand that representing another person’s work as my own is academically dishonest.
2. I understand that copying, even with modifications, a solution from another source (such as the web or another person) as a part of my answer constitutes plagiarism.
3. I understand that sharing parts of my homework solutions (algorithms, software design, text write-up, schematics, code, electronic or hard-copy) is academic dishonesty and helps others plagiarize my work.
4. I understand that protecting my work from possible plagiarism is my responsibility. I understand the importance of saving my work such that it is visible only to me.
5. I understand that passing information that is relevant to a homework/exam to others in the course (either lecture or even in the future!) for their private use constitutes academic dishonesty. I will only discuss material that I am willing to openly post on the discussion board.
6. I understand that academic dishonesty is treated very seriously in this course. I understand that the instructor will report any incident of academic dishonesty to the University’s Academic Judiciary.
7. I understand that the penalty for academic dishonesty might not be immediately administered. For instance, cheating on a homework assignment may be discovered and penalized after the grades for that homework have been recorded.
8. I understand that buying or paying another entity for any code, partial or in its entirety, and submitting it as my own work is considered academic dishonesty.
9. I understand that there are no extenuating circumstances for academic dishonesty.

