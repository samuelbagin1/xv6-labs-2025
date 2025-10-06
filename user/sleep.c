#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"

int
main(int argc, char *argv[])
{

    if (argc < 2) {
        write(2, "Error: No arguments\n", 21);
        exit(1);
    }

    int n = atoi(argv[1]);
    pause(n);

    exit(0);
}
