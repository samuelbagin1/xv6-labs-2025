
#include "kernel/types.h"
#include "user/user.h"

void help(char *name) {
    fprintf(2, "Usage: %s <N>\n", name);
    fprintf(2, "\t<N> should be positive integer");
    exit(-1);
}

int main(int argc, char *argv[]) {
    if (argc!=2) {
        help(argv[0]);
    }

    int n = atoi(argv[1]);
    if (n==0) help(argv[0]);

    pause(n);

    exit(0);
}