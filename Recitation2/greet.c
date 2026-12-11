#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char *make_greeting(const char *name) {
    char *buf = malloc(strlen(name) + 7);
    sprintf(buf, "Hello, %s", name);
    return buf;
}

int main(int argc, char *argv[]) {
    for (int i = 1; i < argc; i++) {
        printf("%s\n", make_greeting(argv[i]));
    }
    return 0;
}
