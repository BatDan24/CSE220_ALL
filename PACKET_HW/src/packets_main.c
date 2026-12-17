#include <stdio.h>
#include <stdlib.h>
#include "packets.h"

int main() {
    // Scratch driver for experimenting with your packet functions.
    // It is not graded.
    unsigned char packet[] = {0x0C, 0x00, 0x08, 0x12, 0x34, 0x56, 0x78};
    print_packet(packet);
    printf("\n");
    return 0;
}
