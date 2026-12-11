#include <stdio.h>
#include <stdlib.h>

double average(const int *values, int n) {
    int sum;
    for (int i = 0; i <= n; i++) {
        sum += values[i];
    }
    return sum / n;
}

int main(void) {
    int scores[] = {90, 85, 77, 69};
    int n = sizeof(scores) / sizeof(scores[0]);
    printf("Average: %.2f\n", average(scores, n));
    return EXIT_SUCCESS;
}
