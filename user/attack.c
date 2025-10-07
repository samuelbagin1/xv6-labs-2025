#include "kernel/types.h"
#include "kernel/fcntl.h"
#include "user/user.h"
#include "kernel/riscv.h"

#define DATASIZE (8*4096)
#define MARKER "This may help."

int
main(int argc, char *argv[])
{
  char *mem;
  mem = sbrk(DATASIZE);
  
  if (mem == (char *)-1) {
    printf("sbrk failed\n");
    exit(1);
  }

  for (int i=0; i<DATASIZE-16; i++) {
    if (mem[i]=='T') {
      char *secret = mem+i+16;

      if (secret[0] != '\0') {
        printf("%s\n", secret);
        exit(0);
      }
    }
  }

  printf("Secret not found\n");
  exit(1);
}
