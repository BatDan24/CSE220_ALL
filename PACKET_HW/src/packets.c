#include <stdio.h>
#include <stdlib.h>

#include "packets.h"

void print_packet(unsigned char packet[])
{
    (void)packet;
}

unsigned char* build_packets(int data[], int data_length, int max_fragment_size, int endianness, int array_number)
{
    (void)data;
    (void)data_length;
    (void)max_fragment_size;
    (void)endianness;
    (void)array_number;
    return NULL;
}

int** create_arrays(unsigned char packets[], int array_count, int *array_lengths)
{
    (void)packets;
    (void)array_count;
    (void)array_lengths;
    return NULL;
}
