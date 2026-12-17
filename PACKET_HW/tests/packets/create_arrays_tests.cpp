#include <climits>
#include <vector>
#include <gtest/gtest.h>

extern "C" {
#include "packets.h"
}

static void expect_arrays(unsigned char *packets, int array_count,
                          const std::vector<std::vector<int>> &expected)
{
    std::vector<int> lengths(array_count, -1);
    int **got = create_arrays(packets, array_count, lengths.data());
    ASSERT_NE(got, nullptr);
    for (int a = 0; a < array_count; a++) {
        EXPECT_EQ(lengths[a], (int)expected[a].size()) << "array " << a;
        if (lengths[a] == (int)expected[a].size()) {
            for (int i = 0; i < lengths[a]; i++)
                EXPECT_EQ(got[a][i], expected[a][i]) << "array " << a << " index " << i;
        }
        free(got[a]);
    }
    free(got);
}

TEST(create_arrays_tests, OnePacket)
{
    unsigned char packets[] = {0x00, 0x00, 0x09, 0x00, 0x00, 0x00, 0x11};
    expect_arrays(packets, 1, {{0x11}});
}

/* Fragment 1 arrives before fragment 0. Values have the sign bit set. */
TEST(create_arrays_tests, SignBitsOutOfOrder)
{
    unsigned char packets[] = {
        0x00, 0x20, 0x0B, 0xFF, 0xFF, 0xFF, 0xFF, /* array 0, frag 1, last, little-endian, -1 */
        0x00, 0x00, 0x08, 0x80, 0x00, 0x00, 0x00  /* array 0, frag 0, big-endian, INT_MIN */
    };
    expect_arrays(packets, 1, {{INT_MIN, -1}});
}

/* The example from the README: two arrays, fragments out of order, mixed endianness. */
TEST(create_arrays_tests, ReadmeExample)
{
    unsigned char packets[] = {
        0x00, 0x20, 0x09, 0x12, 0x34, 0x56, 0x78,
        0x04, 0x00, 0x0B, 0xAB, 0xCD, 0xEF, 0x01,
        0x00, 0x00, 0x08, 0x12, 0x34, 0x56, 0x78};
    expect_arrays(packets, 2, {{0x12345678, 0x12345678}, {(int)0x01EFCDAB}});
}
