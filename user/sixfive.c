#include "kernel/types.h"
#include "kernel/fcntl.h"
#include "user/user.h"


void porcess(char c) {
    
}

void
sixfive(int fd)
{
  int n;
  char c;

  while((n = read(fd, &c, 1)) > 0) {
    process(c);
  }
  if(n < 0){
    fprintf(2, "sixfive: read error\n");
    exit(1);
  }
}

int
main(int argc, char *argv[])
{
  int fd, i;

  if(argc <= 1){
    cat(0);
    exit(0);
  }

  for(i = 1; i < argc; i++){
    if((fd = open(argv[i], O_RDONLY)) < 0){
      fprintf(2, "sixfive: cannot open %s\n", argv[i]);
      exit(1);
    }
    sixfive(fd);
    close(fd);
  }
  exit(0);
}
