#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include "packets.h"

/*
 * Small print_packet cases. Each argument selects one packet:
 *   0  one positive int, big-endian
 *   1  the README example (three ints, one of them negative)
 *   2  two ints, little-endian
 *   3  INT_MIN and -1, little-endian
 *   4  array 63, fragment 31, encrypted, INT_MAX
 */
int main(int argc, char *argv[])
{
    assert(argc == 2);
    int which = argv[1][0] - '0';

    unsigned char basic[] = {0x0C, 0x00, 0x08, 0x12, 0x34, 0x56, 0x78};
    unsigned char example[] = {
        0x1C, 0x60, 0x19,
        0x00, 0x84, 0x5f, 0xed,
        0xff, 0xff, 0x66, 0x8f,
        0x05, 0x88, 0x81, 0x92};
    unsigned char little[] = {
        0x10, 0x00, 0x13,
        0x78, 0x56, 0x34, 0x12,
        0x01, 0xEF, 0xCD, 0xAB};
    unsigned char signs[] = {
        0x04, 0x00, 0x13,
        0x00, 0x00, 0x00, 0x80,
        0xff, 0xff, 0xff, 0xff};
    unsigned char high_fields[] = {0xFF, 0xE0, 0x0D, 0x7F, 0xFF, 0xFF, 0xFF};

    unsigned char *tests[] = {basic, example, little, signs, high_fields};
    assert(which >= 0 && which < 5);
    print_packet(tests[which]);
    return 0;
}
