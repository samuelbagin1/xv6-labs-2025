#include "kernel/types.h"
#include "kernel/stat.h"
#include "kernel/fcntl.h"
#include "user/user.h"


int main(int argc, char *argv[]) {

    if (argc < 2) {
        write(2, "Error: sixfive <filename>\n", 27);
        exit(1);
    }


    char ch;
    int num = 0;
    char *delim = " -\r\t\n./,";

    for (int i=1; i<argc; i++) {
        int fd = open(argv[i], O_RDONLY);

        if (fd == -1) {
            printf("Error: cannot open file %s\n", argv[i]);
            continue;
        }


        while (read(fd, &ch, 1) == 1) {
            if (num!= -1 && ('0'<=ch && ch<='9')) {
                num = num*10 + (ch - '0');


            } else if (strchr(delim, ch)) {
                if (num>0 && (num%5==0 || num%6==0)) {
                    printf("%d\n", num);
                }
                num=0;


            } else {
                num = -1;
            }
        }

        if (num%5==0 || num%6==0) {
            printf("%d\n", num);
        }

        close(fd);
    }

    exit(0);
}