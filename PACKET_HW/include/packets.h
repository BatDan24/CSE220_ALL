#ifndef __PACKETS_H
#define __PACKETS_H

#define INFO(...) do {fprintf(stderr, "[          ] [ INFO ] "); fprintf(stderr, __VA_ARGS__); fprintf(stderr, "\n"); fflush(stderr);} while(0)
#define ERROR(...) do {fprintf(stderr, "[          ] [ ERR  ] "); fprintf(stderr, __VA_ARGS__); fprintf(stderr, "\n"); fflush(stderr);} while(0) 

// Part 1
void print_packet(unsigned char packet[]);

// Part 2
unsigned char* build_packets(int data[], int data_length, int max_fragment_size, int endianness, int array_number);

// Part 3
int** create_arrays(unsigned char packets[], int array_count, int *array_lengths);

#endif // __PACKETS_H
