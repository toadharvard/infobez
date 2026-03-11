#include <stdio.h>
#include <unistd.h>

int main(void) {
    char buf[32];

    ssize_t n = read(0, buf, 1024);
    if (n <= 0)
        return 0;

    if (n >= 5 &&
        buf[0] == 'A' &&
        buf[1] == 'B' &&
        buf[2] == 'C' &&
        buf[3] == 'D' &&
        buf[4] == 'E') {
        puts("OK");
    }

    return 0;
}
