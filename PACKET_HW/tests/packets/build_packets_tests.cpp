#include <climits>
#include <cstddef>
#include <gtest/gtest.h>

extern "C" {
#include "packets.h"
}

static void expect_bytes(int *data, int count, int max_fragment_size, int endianness,
                         int array_number, const unsigned char *expected, int expected_len)
{
    unsigned char *got = build_packets(data, count, max_fragment_size, endianness, array_number);
    ASSERT_NE(got, nullptr);
    for (int i = 0; i < expected_len; i++)
        EXPECT_EQ(got[i], expected[i]) << "byte " << i;
    free(got);
}

TEST(build_packets_tests, ReadmeOnePacketBigEndian)
{
    int data[] = {0x12345678, (int)0xABCDEF01};
    const unsigned char expected[] = {
        0x0C, 0x00, 0x11, 0x12, 0x34, 0x56, 0x78, 0xAB, 0xCD, 0xEF, 0x01};
    expect_bytes(data, 2, 8, 0, 3, expected, (int)sizeof expected);
}

TEST(build_packets_tests, ReadmeOnePacketLittleEndian)
{
    int data[] = {0x12345678, (int)0xABCDEF01};
    const unsigned char expected[] = {
        0x10, 0x00, 0x13, 0x78, 0x56, 0x34, 0x12, 0x01, 0xEF, 0xCD, 0xAB};
    expect_bytes(data, 2, 8, 1, 4, expected, (int)sizeof expected);
}

TEST(build_packets_tests, ReadmeTwoFragments)
{
    int data[] = {0x12345678, (int)0xABCDEF01};
    const unsigned char expected[] = {
        0x0C, 0x00, 0x08, 0x12, 0x34, 0x56, 0x78,
        0x0C, 0x20, 0x09, 0xAB, 0xCD, 0xEF, 0x01};
    expect_bytes(data, 2, 4, 0, 3, expected, (int)sizeof expected);
}

/* Three ints with room for two per packet, so the last fragment is shorter. */
TEST(build_packets_tests, ShortLastFragment)
{
    int data[] = {1, 2, 3};
    const unsigned char expected[] = {
        0x14, 0x00, 0x10, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x02,
        0x14, 0x20, 0x09, 0x00, 0x00, 0x00, 0x03};
    expect_bytes(data, 3, 8, 0, 5, expected, (int)sizeof expected);
}

/* High bit set in the top byte. Must not sign-extend when the bytes are stored. */
TEST(build_packets_tests, SignBitsLittleEndian)
{
    int data[] = {INT_MIN, -1};
    const unsigned char expected[] = {
        0x04, 0x00, 0x13,
        0x00, 0x00, 0x00, 0x80,
        0xFF, 0xFF, 0xFF, 0xFF};
    expect_bytes(data, 2, 8, 1, 1, expected, (int)sizeof expected);
}
