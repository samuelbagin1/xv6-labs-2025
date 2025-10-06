
user/_sixfive:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/stat.h"
#include "kernel/fcntl.h"
#include "user/user.h"


int main(int argc, char *argv[]) {
   0:	7119                	addi	sp,sp,-128
   2:	fc86                	sd	ra,120(sp)
   4:	f8a2                	sd	s0,112(sp)
   6:	0100                	addi	s0,sp,128

    if (argc < 2) {
   8:	4785                	li	a5,1
   a:	04a7d463          	bge	a5,a0,52 <main+0x52>
   e:	f4a6                	sd	s1,104(sp)
  10:	f0ca                	sd	s2,96(sp)
  12:	ecce                	sd	s3,88(sp)
  14:	e8d2                	sd	s4,80(sp)
  16:	e4d6                	sd	s5,72(sp)
  18:	e0da                	sd	s6,64(sp)
  1a:	fc5e                	sd	s7,56(sp)
  1c:	f862                	sd	s8,48(sp)
  1e:	f466                	sd	s9,40(sp)
  20:	f06a                	sd	s10,32(sp)
  22:	ec6e                	sd	s11,24(sp)
  24:	00858b93          	addi	s7,a1,8
  28:	ffe50c9b          	addiw	s9,a0,-2
  2c:	020c9793          	slli	a5,s9,0x20
  30:	01d7dc93          	srli	s9,a5,0x1d
  34:	05c1                	addi	a1,a1,16
  36:	9cae                	add	s9,s9,a1
        exit(1);
    }


    char ch;
    int num = 0;
  38:	4481                	li	s1,0
    char *delim = " -\r\t\n./,";

    for (int i=1; i<argc; i++) {
        int fd = open(argv[i], O_RDONLY);

        if (fd == -1) {
  3a:	5a7d                	li	s4,-1
            printf("Error: cannot open file %s\n", argv[i]);
            continue;
        }


        while (read(fd, &ch, 1) == 1) {
  3c:	f8f40a93          	addi	s5,s0,-113
            if (num!= -1 && ('0'<=ch && ch<='9')) {
                num = num*10 + (ch - '0');


            } else if (strchr(delim, ch)) {
                if (num>0 && (num%5==0 || num%6==0)) {
  40:	66666c37          	lui	s8,0x66666
  44:	667c0c13          	addi	s8,s8,1639 # 66666667 <base+0x66665657>
  48:	2aaabd37          	lui	s10,0x2aaab
  4c:	aabd0d13          	addi	s10,s10,-1365 # 2aaaaaab <base+0x2aaa9a9b>
  50:	a205                	j	170 <main+0x170>
  52:	f4a6                	sd	s1,104(sp)
  54:	f0ca                	sd	s2,96(sp)
  56:	ecce                	sd	s3,88(sp)
  58:	e8d2                	sd	s4,80(sp)
  5a:	e4d6                	sd	s5,72(sp)
  5c:	e0da                	sd	s6,64(sp)
  5e:	fc5e                	sd	s7,56(sp)
  60:	f862                	sd	s8,48(sp)
  62:	f466                	sd	s9,40(sp)
  64:	f06a                	sd	s10,32(sp)
  66:	ec6e                	sd	s11,24(sp)
        write(2, "Error: sixfive <filename>\n", 27);
  68:	466d                	li	a2,27
  6a:	00001597          	auipc	a1,0x1
  6e:	9e658593          	addi	a1,a1,-1562 # a50 <malloc+0xfa>
  72:	4509                	li	a0,2
  74:	3fe000ef          	jal	472 <write>
        exit(1);
  78:	4505                	li	a0,1
  7a:	3d8000ef          	jal	452 <exit>
            printf("Error: cannot open file %s\n", argv[i]);
  7e:	000bb583          	ld	a1,0(s7)
  82:	00001517          	auipc	a0,0x1
  86:	9ee50513          	addi	a0,a0,-1554 # a70 <malloc+0x11a>
  8a:	015000ef          	jal	89e <printf>
            continue;
  8e:	a8f1                	j	16a <main+0x16a>
            } else if (strchr(delim, ch)) {
  90:	f8f44583          	lbu	a1,-113(s0)
  94:	855a                	mv	a0,s6
  96:	1b8000ef          	jal	24e <strchr>
  9a:	c139                	beqz	a0,e0 <main+0xe0>
                if (num>0 && (num%5==0 || num%6==0)) {
  9c:	06905f63          	blez	s1,11a <main+0x11a>
  a0:	038487b3          	mul	a5,s1,s8
  a4:	9785                	srai	a5,a5,0x21
  a6:	41f4d71b          	sraiw	a4,s1,0x1f
  aa:	9f99                	subw	a5,a5,a4
  ac:	0027971b          	slliw	a4,a5,0x2
  b0:	9fb9                	addw	a5,a5,a4
  b2:	40f487bb          	subw	a5,s1,a5
  b6:	cf99                	beqz	a5,d4 <main+0xd4>
  b8:	03a48733          	mul	a4,s1,s10
  bc:	9301                	srli	a4,a4,0x20
  be:	41f4d79b          	sraiw	a5,s1,0x1f
  c2:	9f1d                	subw	a4,a4,a5
  c4:	0017179b          	slliw	a5,a4,0x1
  c8:	9fb9                	addw	a5,a5,a4
  ca:	0017979b          	slliw	a5,a5,0x1
  ce:	40f487bb          	subw	a5,s1,a5
  d2:	e7b1                	bnez	a5,11e <main+0x11e>
                    printf("%d\n", num);
  d4:	85a6                	mv	a1,s1
  d6:	856e                	mv	a0,s11
  d8:	7c6000ef          	jal	89e <printf>
                }
                num=0;
  dc:	4481                	li	s1,0
  de:	a011                	j	e2 <main+0xe2>


            } else {
                num = -1;
  e0:	84d2                	mv	s1,s4
        while (read(fd, &ch, 1) == 1) {
  e2:	864a                	mv	a2,s2
  e4:	85d6                	mv	a1,s5
  e6:	854e                	mv	a0,s3
  e8:	382000ef          	jal	46a <read>
  ec:	03251b63          	bne	a0,s2,122 <main+0x122>
            if (num!= -1 && ('0'<=ch && ch<='9')) {
  f0:	fb4480e3          	beq	s1,s4,90 <main+0x90>
  f4:	f8f44703          	lbu	a4,-113(s0)
  f8:	fd07079b          	addiw	a5,a4,-48
  fc:	0ff7f793          	zext.b	a5,a5
 100:	46a5                	li	a3,9
 102:	f8f6e7e3          	bltu	a3,a5,90 <main+0x90>
                num = num*10 + (ch - '0');
 106:	0024979b          	slliw	a5,s1,0x2
 10a:	9fa5                	addw	a5,a5,s1
 10c:	0017979b          	slliw	a5,a5,0x1
 110:	fd07071b          	addiw	a4,a4,-48
 114:	00f704bb          	addw	s1,a4,a5
 118:	b7e9                	j	e2 <main+0xe2>
                num=0;
 11a:	4481                	li	s1,0
 11c:	b7d9                	j	e2 <main+0xe2>
 11e:	4481                	li	s1,0
 120:	b7c9                	j	e2 <main+0xe2>
            }
        }

        if (num%5==0 || num%6==0) {
 122:	038487b3          	mul	a5,s1,s8
 126:	9785                	srai	a5,a5,0x21
 128:	41f4d71b          	sraiw	a4,s1,0x1f
 12c:	9f99                	subw	a5,a5,a4
 12e:	0027971b          	slliw	a4,a5,0x2
 132:	9fb9                	addw	a5,a5,a4
 134:	40f487bb          	subw	a5,s1,a5
 138:	cf99                	beqz	a5,156 <main+0x156>
 13a:	03a48733          	mul	a4,s1,s10
 13e:	9301                	srli	a4,a4,0x20
 140:	41f4d79b          	sraiw	a5,s1,0x1f
 144:	9f1d                	subw	a4,a4,a5
 146:	0017179b          	slliw	a5,a4,0x1
 14a:	9fb9                	addw	a5,a5,a4
 14c:	0017979b          	slliw	a5,a5,0x1
 150:	40f487bb          	subw	a5,s1,a5
 154:	eb81                	bnez	a5,164 <main+0x164>
            printf("%d\n", num);
 156:	85a6                	mv	a1,s1
 158:	00001517          	auipc	a0,0x1
 15c:	94850513          	addi	a0,a0,-1720 # aa0 <malloc+0x14a>
 160:	73e000ef          	jal	89e <printf>
        }

        close(fd);
 164:	854e                	mv	a0,s3
 166:	314000ef          	jal	47a <close>
    for (int i=1; i<argc; i++) {
 16a:	0ba1                	addi	s7,s7,8
 16c:	039b8463          	beq	s7,s9,194 <main+0x194>
        int fd = open(argv[i], O_RDONLY);
 170:	4581                	li	a1,0
 172:	000bb503          	ld	a0,0(s7)
 176:	31c000ef          	jal	492 <open>
 17a:	89aa                	mv	s3,a0
        if (fd == -1) {
 17c:	f14501e3          	beq	a0,s4,7e <main+0x7e>
        while (read(fd, &ch, 1) == 1) {
 180:	4905                	li	s2,1
            } else if (strchr(delim, ch)) {
 182:	00001b17          	auipc	s6,0x1
 186:	90eb0b13          	addi	s6,s6,-1778 # a90 <malloc+0x13a>
                    printf("%d\n", num);
 18a:	00001d97          	auipc	s11,0x1
 18e:	916d8d93          	addi	s11,s11,-1770 # aa0 <malloc+0x14a>
 192:	bf81                	j	e2 <main+0xe2>
    }

    exit(0);
 194:	4501                	li	a0,0
 196:	2bc000ef          	jal	452 <exit>

000000000000019a <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start()
{
 19a:	1141                	addi	sp,sp,-16
 19c:	e406                	sd	ra,8(sp)
 19e:	e022                	sd	s0,0(sp)
 1a0:	0800                	addi	s0,sp,16
  extern int main();
  main();
 1a2:	e5fff0ef          	jal	0 <main>
  exit(0);
 1a6:	4501                	li	a0,0
 1a8:	2aa000ef          	jal	452 <exit>

00000000000001ac <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
 1ac:	1141                	addi	sp,sp,-16
 1ae:	e406                	sd	ra,8(sp)
 1b0:	e022                	sd	s0,0(sp)
 1b2:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1b4:	87aa                	mv	a5,a0
 1b6:	0585                	addi	a1,a1,1
 1b8:	0785                	addi	a5,a5,1
 1ba:	fff5c703          	lbu	a4,-1(a1)
 1be:	fee78fa3          	sb	a4,-1(a5)
 1c2:	fb75                	bnez	a4,1b6 <strcpy+0xa>
    ;
  return os;
}
 1c4:	60a2                	ld	ra,8(sp)
 1c6:	6402                	ld	s0,0(sp)
 1c8:	0141                	addi	sp,sp,16
 1ca:	8082                	ret

00000000000001cc <strcmp>:

int
strcmp(const char *p, const char *q)
{
 1cc:	1141                	addi	sp,sp,-16
 1ce:	e406                	sd	ra,8(sp)
 1d0:	e022                	sd	s0,0(sp)
 1d2:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 1d4:	00054783          	lbu	a5,0(a0)
 1d8:	cb91                	beqz	a5,1ec <strcmp+0x20>
 1da:	0005c703          	lbu	a4,0(a1)
 1de:	00f71763          	bne	a4,a5,1ec <strcmp+0x20>
    p++, q++;
 1e2:	0505                	addi	a0,a0,1
 1e4:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 1e6:	00054783          	lbu	a5,0(a0)
 1ea:	fbe5                	bnez	a5,1da <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
 1ec:	0005c503          	lbu	a0,0(a1)
}
 1f0:	40a7853b          	subw	a0,a5,a0
 1f4:	60a2                	ld	ra,8(sp)
 1f6:	6402                	ld	s0,0(sp)
 1f8:	0141                	addi	sp,sp,16
 1fa:	8082                	ret

00000000000001fc <strlen>:

uint
strlen(const char *s)
{
 1fc:	1141                	addi	sp,sp,-16
 1fe:	e406                	sd	ra,8(sp)
 200:	e022                	sd	s0,0(sp)
 202:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 204:	00054783          	lbu	a5,0(a0)
 208:	cf91                	beqz	a5,224 <strlen+0x28>
 20a:	00150793          	addi	a5,a0,1
 20e:	86be                	mv	a3,a5
 210:	0785                	addi	a5,a5,1
 212:	fff7c703          	lbu	a4,-1(a5)
 216:	ff65                	bnez	a4,20e <strlen+0x12>
 218:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
 21c:	60a2                	ld	ra,8(sp)
 21e:	6402                	ld	s0,0(sp)
 220:	0141                	addi	sp,sp,16
 222:	8082                	ret
  for(n = 0; s[n]; n++)
 224:	4501                	li	a0,0
 226:	bfdd                	j	21c <strlen+0x20>

0000000000000228 <memset>:

void*
memset(void *dst, int c, uint n)
{
 228:	1141                	addi	sp,sp,-16
 22a:	e406                	sd	ra,8(sp)
 22c:	e022                	sd	s0,0(sp)
 22e:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 230:	ca19                	beqz	a2,246 <memset+0x1e>
 232:	87aa                	mv	a5,a0
 234:	1602                	slli	a2,a2,0x20
 236:	9201                	srli	a2,a2,0x20
 238:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 23c:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 240:	0785                	addi	a5,a5,1
 242:	fee79de3          	bne	a5,a4,23c <memset+0x14>
  }
  return dst;
}
 246:	60a2                	ld	ra,8(sp)
 248:	6402                	ld	s0,0(sp)
 24a:	0141                	addi	sp,sp,16
 24c:	8082                	ret

000000000000024e <strchr>:

char*
strchr(const char *s, char c)
{
 24e:	1141                	addi	sp,sp,-16
 250:	e406                	sd	ra,8(sp)
 252:	e022                	sd	s0,0(sp)
 254:	0800                	addi	s0,sp,16
  for(; *s; s++)
 256:	00054783          	lbu	a5,0(a0)
 25a:	cf81                	beqz	a5,272 <strchr+0x24>
    if(*s == c)
 25c:	00f58763          	beq	a1,a5,26a <strchr+0x1c>
  for(; *s; s++)
 260:	0505                	addi	a0,a0,1
 262:	00054783          	lbu	a5,0(a0)
 266:	fbfd                	bnez	a5,25c <strchr+0xe>
      return (char*)s;
  return 0;
 268:	4501                	li	a0,0
}
 26a:	60a2                	ld	ra,8(sp)
 26c:	6402                	ld	s0,0(sp)
 26e:	0141                	addi	sp,sp,16
 270:	8082                	ret
  return 0;
 272:	4501                	li	a0,0
 274:	bfdd                	j	26a <strchr+0x1c>

0000000000000276 <gets>:

char*
gets(char *buf, int max)
{
 276:	711d                	addi	sp,sp,-96
 278:	ec86                	sd	ra,88(sp)
 27a:	e8a2                	sd	s0,80(sp)
 27c:	e4a6                	sd	s1,72(sp)
 27e:	e0ca                	sd	s2,64(sp)
 280:	fc4e                	sd	s3,56(sp)
 282:	f852                	sd	s4,48(sp)
 284:	f456                	sd	s5,40(sp)
 286:	f05a                	sd	s6,32(sp)
 288:	ec5e                	sd	s7,24(sp)
 28a:	e862                	sd	s8,16(sp)
 28c:	1080                	addi	s0,sp,96
 28e:	8baa                	mv	s7,a0
 290:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 292:	892a                	mv	s2,a0
 294:	4481                	li	s1,0
    cc = read(0, &c, 1);
 296:	faf40b13          	addi	s6,s0,-81
 29a:	4a85                	li	s5,1
  for(i=0; i+1 < max; ){
 29c:	8c26                	mv	s8,s1
 29e:	0014899b          	addiw	s3,s1,1
 2a2:	84ce                	mv	s1,s3
 2a4:	0349d463          	bge	s3,s4,2cc <gets+0x56>
    cc = read(0, &c, 1);
 2a8:	8656                	mv	a2,s5
 2aa:	85da                	mv	a1,s6
 2ac:	4501                	li	a0,0
 2ae:	1bc000ef          	jal	46a <read>
    if(cc < 1)
 2b2:	00a05d63          	blez	a0,2cc <gets+0x56>
      break;
    buf[i++] = c;
 2b6:	faf44783          	lbu	a5,-81(s0)
 2ba:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 2be:	0905                	addi	s2,s2,1
 2c0:	ff678713          	addi	a4,a5,-10
 2c4:	c319                	beqz	a4,2ca <gets+0x54>
 2c6:	17cd                	addi	a5,a5,-13
 2c8:	fbf1                	bnez	a5,29c <gets+0x26>
    buf[i++] = c;
 2ca:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
 2cc:	9c5e                	add	s8,s8,s7
 2ce:	000c0023          	sb	zero,0(s8)
  return buf;
}
 2d2:	855e                	mv	a0,s7
 2d4:	60e6                	ld	ra,88(sp)
 2d6:	6446                	ld	s0,80(sp)
 2d8:	64a6                	ld	s1,72(sp)
 2da:	6906                	ld	s2,64(sp)
 2dc:	79e2                	ld	s3,56(sp)
 2de:	7a42                	ld	s4,48(sp)
 2e0:	7aa2                	ld	s5,40(sp)
 2e2:	7b02                	ld	s6,32(sp)
 2e4:	6be2                	ld	s7,24(sp)
 2e6:	6c42                	ld	s8,16(sp)
 2e8:	6125                	addi	sp,sp,96
 2ea:	8082                	ret

00000000000002ec <stat>:

int
stat(const char *n, struct stat *st)
{
 2ec:	1101                	addi	sp,sp,-32
 2ee:	ec06                	sd	ra,24(sp)
 2f0:	e822                	sd	s0,16(sp)
 2f2:	e04a                	sd	s2,0(sp)
 2f4:	1000                	addi	s0,sp,32
 2f6:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 2f8:	4581                	li	a1,0
 2fa:	198000ef          	jal	492 <open>
  if(fd < 0)
 2fe:	02054263          	bltz	a0,322 <stat+0x36>
 302:	e426                	sd	s1,8(sp)
 304:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 306:	85ca                	mv	a1,s2
 308:	1a2000ef          	jal	4aa <fstat>
 30c:	892a                	mv	s2,a0
  close(fd);
 30e:	8526                	mv	a0,s1
 310:	16a000ef          	jal	47a <close>
  return r;
 314:	64a2                	ld	s1,8(sp)
}
 316:	854a                	mv	a0,s2
 318:	60e2                	ld	ra,24(sp)
 31a:	6442                	ld	s0,16(sp)
 31c:	6902                	ld	s2,0(sp)
 31e:	6105                	addi	sp,sp,32
 320:	8082                	ret
    return -1;
 322:	57fd                	li	a5,-1
 324:	893e                	mv	s2,a5
 326:	bfc5                	j	316 <stat+0x2a>

0000000000000328 <atoi>:

int
atoi(const char *s)
{
 328:	1141                	addi	sp,sp,-16
 32a:	e406                	sd	ra,8(sp)
 32c:	e022                	sd	s0,0(sp)
 32e:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 330:	00054683          	lbu	a3,0(a0)
 334:	fd06879b          	addiw	a5,a3,-48
 338:	0ff7f793          	zext.b	a5,a5
 33c:	4625                	li	a2,9
 33e:	02f66963          	bltu	a2,a5,370 <atoi+0x48>
 342:	872a                	mv	a4,a0
  n = 0;
 344:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
 346:	0705                	addi	a4,a4,1
 348:	0025179b          	slliw	a5,a0,0x2
 34c:	9fa9                	addw	a5,a5,a0
 34e:	0017979b          	slliw	a5,a5,0x1
 352:	9fb5                	addw	a5,a5,a3
 354:	fd07851b          	addiw	a0,a5,-48
  while('0' <= *s && *s <= '9')
 358:	00074683          	lbu	a3,0(a4)
 35c:	fd06879b          	addiw	a5,a3,-48
 360:	0ff7f793          	zext.b	a5,a5
 364:	fef671e3          	bgeu	a2,a5,346 <atoi+0x1e>
  return n;
}
 368:	60a2                	ld	ra,8(sp)
 36a:	6402                	ld	s0,0(sp)
 36c:	0141                	addi	sp,sp,16
 36e:	8082                	ret
  n = 0;
 370:	4501                	li	a0,0
 372:	bfdd                	j	368 <atoi+0x40>

0000000000000374 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 374:	1141                	addi	sp,sp,-16
 376:	e406                	sd	ra,8(sp)
 378:	e022                	sd	s0,0(sp)
 37a:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 37c:	02b57563          	bgeu	a0,a1,3a6 <memmove+0x32>
    while(n-- > 0)
 380:	00c05f63          	blez	a2,39e <memmove+0x2a>
 384:	1602                	slli	a2,a2,0x20
 386:	9201                	srli	a2,a2,0x20
 388:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 38c:	872a                	mv	a4,a0
      *dst++ = *src++;
 38e:	0585                	addi	a1,a1,1
 390:	0705                	addi	a4,a4,1
 392:	fff5c683          	lbu	a3,-1(a1)
 396:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 39a:	fee79ae3          	bne	a5,a4,38e <memmove+0x1a>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 39e:	60a2                	ld	ra,8(sp)
 3a0:	6402                	ld	s0,0(sp)
 3a2:	0141                	addi	sp,sp,16
 3a4:	8082                	ret
    while(n-- > 0)
 3a6:	fec05ce3          	blez	a2,39e <memmove+0x2a>
    dst += n;
 3aa:	00c50733          	add	a4,a0,a2
    src += n;
 3ae:	95b2                	add	a1,a1,a2
 3b0:	fff6079b          	addiw	a5,a2,-1
 3b4:	1782                	slli	a5,a5,0x20
 3b6:	9381                	srli	a5,a5,0x20
 3b8:	fff7c793          	not	a5,a5
 3bc:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 3be:	15fd                	addi	a1,a1,-1
 3c0:	177d                	addi	a4,a4,-1
 3c2:	0005c683          	lbu	a3,0(a1)
 3c6:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 3ca:	fef71ae3          	bne	a4,a5,3be <memmove+0x4a>
 3ce:	bfc1                	j	39e <memmove+0x2a>

00000000000003d0 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 3d0:	1141                	addi	sp,sp,-16
 3d2:	e406                	sd	ra,8(sp)
 3d4:	e022                	sd	s0,0(sp)
 3d6:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 3d8:	c61d                	beqz	a2,406 <memcmp+0x36>
 3da:	1602                	slli	a2,a2,0x20
 3dc:	9201                	srli	a2,a2,0x20
 3de:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
 3e2:	00054783          	lbu	a5,0(a0)
 3e6:	0005c703          	lbu	a4,0(a1)
 3ea:	00e79863          	bne	a5,a4,3fa <memcmp+0x2a>
      return *p1 - *p2;
    }
    p1++;
 3ee:	0505                	addi	a0,a0,1
    p2++;
 3f0:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 3f2:	fed518e3          	bne	a0,a3,3e2 <memcmp+0x12>
  }
  return 0;
 3f6:	4501                	li	a0,0
 3f8:	a019                	j	3fe <memcmp+0x2e>
      return *p1 - *p2;
 3fa:	40e7853b          	subw	a0,a5,a4
}
 3fe:	60a2                	ld	ra,8(sp)
 400:	6402                	ld	s0,0(sp)
 402:	0141                	addi	sp,sp,16
 404:	8082                	ret
  return 0;
 406:	4501                	li	a0,0
 408:	bfdd                	j	3fe <memcmp+0x2e>

000000000000040a <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 40a:	1141                	addi	sp,sp,-16
 40c:	e406                	sd	ra,8(sp)
 40e:	e022                	sd	s0,0(sp)
 410:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 412:	f63ff0ef          	jal	374 <memmove>
}
 416:	60a2                	ld	ra,8(sp)
 418:	6402                	ld	s0,0(sp)
 41a:	0141                	addi	sp,sp,16
 41c:	8082                	ret

000000000000041e <sbrk>:

char *
sbrk(int n) {
 41e:	1141                	addi	sp,sp,-16
 420:	e406                	sd	ra,8(sp)
 422:	e022                	sd	s0,0(sp)
 424:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 426:	4585                	li	a1,1
 428:	0b2000ef          	jal	4da <sys_sbrk>
}
 42c:	60a2                	ld	ra,8(sp)
 42e:	6402                	ld	s0,0(sp)
 430:	0141                	addi	sp,sp,16
 432:	8082                	ret

0000000000000434 <sbrklazy>:

char *
sbrklazy(int n) {
 434:	1141                	addi	sp,sp,-16
 436:	e406                	sd	ra,8(sp)
 438:	e022                	sd	s0,0(sp)
 43a:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 43c:	4589                	li	a1,2
 43e:	09c000ef          	jal	4da <sys_sbrk>
}
 442:	60a2                	ld	ra,8(sp)
 444:	6402                	ld	s0,0(sp)
 446:	0141                	addi	sp,sp,16
 448:	8082                	ret

000000000000044a <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 44a:	4885                	li	a7,1
 ecall
 44c:	00000073          	ecall
 ret
 450:	8082                	ret

0000000000000452 <exit>:
.global exit
exit:
 li a7, SYS_exit
 452:	4889                	li	a7,2
 ecall
 454:	00000073          	ecall
 ret
 458:	8082                	ret

000000000000045a <wait>:
.global wait
wait:
 li a7, SYS_wait
 45a:	488d                	li	a7,3
 ecall
 45c:	00000073          	ecall
 ret
 460:	8082                	ret

0000000000000462 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 462:	4891                	li	a7,4
 ecall
 464:	00000073          	ecall
 ret
 468:	8082                	ret

000000000000046a <read>:
.global read
read:
 li a7, SYS_read
 46a:	4895                	li	a7,5
 ecall
 46c:	00000073          	ecall
 ret
 470:	8082                	ret

0000000000000472 <write>:
.global write
write:
 li a7, SYS_write
 472:	48c1                	li	a7,16
 ecall
 474:	00000073          	ecall
 ret
 478:	8082                	ret

000000000000047a <close>:
.global close
close:
 li a7, SYS_close
 47a:	48d5                	li	a7,21
 ecall
 47c:	00000073          	ecall
 ret
 480:	8082                	ret

0000000000000482 <kill>:
.global kill
kill:
 li a7, SYS_kill
 482:	4899                	li	a7,6
 ecall
 484:	00000073          	ecall
 ret
 488:	8082                	ret

000000000000048a <exec>:
.global exec
exec:
 li a7, SYS_exec
 48a:	489d                	li	a7,7
 ecall
 48c:	00000073          	ecall
 ret
 490:	8082                	ret

0000000000000492 <open>:
.global open
open:
 li a7, SYS_open
 492:	48bd                	li	a7,15
 ecall
 494:	00000073          	ecall
 ret
 498:	8082                	ret

000000000000049a <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 49a:	48c5                	li	a7,17
 ecall
 49c:	00000073          	ecall
 ret
 4a0:	8082                	ret

00000000000004a2 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 4a2:	48c9                	li	a7,18
 ecall
 4a4:	00000073          	ecall
 ret
 4a8:	8082                	ret

00000000000004aa <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 4aa:	48a1                	li	a7,8
 ecall
 4ac:	00000073          	ecall
 ret
 4b0:	8082                	ret

00000000000004b2 <link>:
.global link
link:
 li a7, SYS_link
 4b2:	48cd                	li	a7,19
 ecall
 4b4:	00000073          	ecall
 ret
 4b8:	8082                	ret

00000000000004ba <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4ba:	48d1                	li	a7,20
 ecall
 4bc:	00000073          	ecall
 ret
 4c0:	8082                	ret

00000000000004c2 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4c2:	48a5                	li	a7,9
 ecall
 4c4:	00000073          	ecall
 ret
 4c8:	8082                	ret

00000000000004ca <dup>:
.global dup
dup:
 li a7, SYS_dup
 4ca:	48a9                	li	a7,10
 ecall
 4cc:	00000073          	ecall
 ret
 4d0:	8082                	ret

00000000000004d2 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4d2:	48ad                	li	a7,11
 ecall
 4d4:	00000073          	ecall
 ret
 4d8:	8082                	ret

00000000000004da <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 4da:	48b1                	li	a7,12
 ecall
 4dc:	00000073          	ecall
 ret
 4e0:	8082                	ret

00000000000004e2 <pause>:
.global pause
pause:
 li a7, SYS_pause
 4e2:	48b5                	li	a7,13
 ecall
 4e4:	00000073          	ecall
 ret
 4e8:	8082                	ret

00000000000004ea <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4ea:	48b9                	li	a7,14
 ecall
 4ec:	00000073          	ecall
 ret
 4f0:	8082                	ret

00000000000004f2 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 4f2:	1101                	addi	sp,sp,-32
 4f4:	ec06                	sd	ra,24(sp)
 4f6:	e822                	sd	s0,16(sp)
 4f8:	1000                	addi	s0,sp,32
 4fa:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 4fe:	4605                	li	a2,1
 500:	fef40593          	addi	a1,s0,-17
 504:	f6fff0ef          	jal	472 <write>
}
 508:	60e2                	ld	ra,24(sp)
 50a:	6442                	ld	s0,16(sp)
 50c:	6105                	addi	sp,sp,32
 50e:	8082                	ret

0000000000000510 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 510:	715d                	addi	sp,sp,-80
 512:	e486                	sd	ra,72(sp)
 514:	e0a2                	sd	s0,64(sp)
 516:	f84a                	sd	s2,48(sp)
 518:	f44e                	sd	s3,40(sp)
 51a:	0880                	addi	s0,sp,80
 51c:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 51e:	cac1                	beqz	a3,5ae <printint+0x9e>
 520:	0805d763          	bgez	a1,5ae <printint+0x9e>
    neg = 1;
    x = -xx;
 524:	40b005bb          	negw	a1,a1
    neg = 1;
 528:	4305                	li	t1,1
  } else {
    x = xx;
  }

  i = 0;
 52a:	fb840993          	addi	s3,s0,-72
  neg = 0;
 52e:	86ce                	mv	a3,s3
  i = 0;
 530:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 532:	00000817          	auipc	a6,0x0
 536:	57e80813          	addi	a6,a6,1406 # ab0 <digits>
 53a:	88ba                	mv	a7,a4
 53c:	0017051b          	addiw	a0,a4,1
 540:	872a                	mv	a4,a0
 542:	02c5f7bb          	remuw	a5,a1,a2
 546:	1782                	slli	a5,a5,0x20
 548:	9381                	srli	a5,a5,0x20
 54a:	97c2                	add	a5,a5,a6
 54c:	0007c783          	lbu	a5,0(a5)
 550:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 554:	87ae                	mv	a5,a1
 556:	02c5d5bb          	divuw	a1,a1,a2
 55a:	0685                	addi	a3,a3,1
 55c:	fcc7ffe3          	bgeu	a5,a2,53a <printint+0x2a>
  if(neg)
 560:	00030c63          	beqz	t1,578 <printint+0x68>
    buf[i++] = '-';
 564:	fd050793          	addi	a5,a0,-48
 568:	00878533          	add	a0,a5,s0
 56c:	02d00793          	li	a5,45
 570:	fef50423          	sb	a5,-24(a0)
 574:	0028871b          	addiw	a4,a7,2

  while(--i >= 0)
 578:	02e05563          	blez	a4,5a2 <printint+0x92>
 57c:	fc26                	sd	s1,56(sp)
 57e:	377d                	addiw	a4,a4,-1
 580:	00e984b3          	add	s1,s3,a4
 584:	19fd                	addi	s3,s3,-1
 586:	99ba                	add	s3,s3,a4
 588:	1702                	slli	a4,a4,0x20
 58a:	9301                	srli	a4,a4,0x20
 58c:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 590:	0004c583          	lbu	a1,0(s1)
 594:	854a                	mv	a0,s2
 596:	f5dff0ef          	jal	4f2 <putc>
  while(--i >= 0)
 59a:	14fd                	addi	s1,s1,-1
 59c:	ff349ae3          	bne	s1,s3,590 <printint+0x80>
 5a0:	74e2                	ld	s1,56(sp)
}
 5a2:	60a6                	ld	ra,72(sp)
 5a4:	6406                	ld	s0,64(sp)
 5a6:	7942                	ld	s2,48(sp)
 5a8:	79a2                	ld	s3,40(sp)
 5aa:	6161                	addi	sp,sp,80
 5ac:	8082                	ret
    x = xx;
 5ae:	2581                	sext.w	a1,a1
  neg = 0;
 5b0:	4301                	li	t1,0
 5b2:	bfa5                	j	52a <printint+0x1a>

00000000000005b4 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 5b4:	711d                	addi	sp,sp,-96
 5b6:	ec86                	sd	ra,88(sp)
 5b8:	e8a2                	sd	s0,80(sp)
 5ba:	e4a6                	sd	s1,72(sp)
 5bc:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 5be:	0005c483          	lbu	s1,0(a1)
 5c2:	22048363          	beqz	s1,7e8 <vprintf+0x234>
 5c6:	e0ca                	sd	s2,64(sp)
 5c8:	fc4e                	sd	s3,56(sp)
 5ca:	f852                	sd	s4,48(sp)
 5cc:	f456                	sd	s5,40(sp)
 5ce:	f05a                	sd	s6,32(sp)
 5d0:	ec5e                	sd	s7,24(sp)
 5d2:	e862                	sd	s8,16(sp)
 5d4:	8b2a                	mv	s6,a0
 5d6:	8a2e                	mv	s4,a1
 5d8:	8bb2                	mv	s7,a2
  state = 0;
 5da:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
 5dc:	4901                	li	s2,0
 5de:	4701                	li	a4,0
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
 5e0:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
 5e4:	06400c13          	li	s8,100
 5e8:	a00d                	j	60a <vprintf+0x56>
        putc(fd, c0);
 5ea:	85a6                	mv	a1,s1
 5ec:	855a                	mv	a0,s6
 5ee:	f05ff0ef          	jal	4f2 <putc>
 5f2:	a019                	j	5f8 <vprintf+0x44>
    } else if(state == '%'){
 5f4:	03598363          	beq	s3,s5,61a <vprintf+0x66>
  for(i = 0; fmt[i]; i++){
 5f8:	0019079b          	addiw	a5,s2,1
 5fc:	893e                	mv	s2,a5
 5fe:	873e                	mv	a4,a5
 600:	97d2                	add	a5,a5,s4
 602:	0007c483          	lbu	s1,0(a5)
 606:	1c048a63          	beqz	s1,7da <vprintf+0x226>
    c0 = fmt[i] & 0xff;
 60a:	0004879b          	sext.w	a5,s1
    if(state == 0){
 60e:	fe0993e3          	bnez	s3,5f4 <vprintf+0x40>
      if(c0 == '%'){
 612:	fd579ce3          	bne	a5,s5,5ea <vprintf+0x36>
        state = '%';
 616:	89be                	mv	s3,a5
 618:	b7c5                	j	5f8 <vprintf+0x44>
      if(c0) c1 = fmt[i+1] & 0xff;
 61a:	00ea06b3          	add	a3,s4,a4
 61e:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
 622:	1c060863          	beqz	a2,7f2 <vprintf+0x23e>
      if(c0 == 'd'){
 626:	03878763          	beq	a5,s8,654 <vprintf+0xa0>
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
 62a:	f9478693          	addi	a3,a5,-108
 62e:	0016b693          	seqz	a3,a3
 632:	f9c60593          	addi	a1,a2,-100
 636:	e99d                	bnez	a1,66c <vprintf+0xb8>
 638:	ca95                	beqz	a3,66c <vprintf+0xb8>
        printint(fd, va_arg(ap, uint64), 10, 1);
 63a:	008b8493          	addi	s1,s7,8
 63e:	4685                	li	a3,1
 640:	4629                	li	a2,10
 642:	000bb583          	ld	a1,0(s7)
 646:	855a                	mv	a0,s6
 648:	ec9ff0ef          	jal	510 <printint>
        i += 1;
 64c:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 64e:	8ba6                	mv	s7,s1
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 650:	4981                	li	s3,0
 652:	b75d                	j	5f8 <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
 654:	008b8493          	addi	s1,s7,8
 658:	4685                	li	a3,1
 65a:	4629                	li	a2,10
 65c:	000ba583          	lw	a1,0(s7)
 660:	855a                	mv	a0,s6
 662:	eafff0ef          	jal	510 <printint>
 666:	8ba6                	mv	s7,s1
      state = 0;
 668:	4981                	li	s3,0
 66a:	b779                	j	5f8 <vprintf+0x44>
      if(c1) c2 = fmt[i+2] & 0xff;
 66c:	9752                	add	a4,a4,s4
 66e:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 672:	f9460713          	addi	a4,a2,-108
 676:	00173713          	seqz	a4,a4
 67a:	8f75                	and	a4,a4,a3
 67c:	f9c58513          	addi	a0,a1,-100
 680:	18051363          	bnez	a0,806 <vprintf+0x252>
 684:	18070163          	beqz	a4,806 <vprintf+0x252>
        printint(fd, va_arg(ap, uint64), 10, 1);
 688:	008b8493          	addi	s1,s7,8
 68c:	4685                	li	a3,1
 68e:	4629                	li	a2,10
 690:	000bb583          	ld	a1,0(s7)
 694:	855a                	mv	a0,s6
 696:	e7bff0ef          	jal	510 <printint>
        i += 2;
 69a:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 69c:	8ba6                	mv	s7,s1
      state = 0;
 69e:	4981                	li	s3,0
        i += 2;
 6a0:	bfa1                	j	5f8 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
 6a2:	008b8493          	addi	s1,s7,8
 6a6:	4681                	li	a3,0
 6a8:	4629                	li	a2,10
 6aa:	000be583          	lwu	a1,0(s7)
 6ae:	855a                	mv	a0,s6
 6b0:	e61ff0ef          	jal	510 <printint>
 6b4:	8ba6                	mv	s7,s1
      state = 0;
 6b6:	4981                	li	s3,0
 6b8:	b781                	j	5f8 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6ba:	008b8493          	addi	s1,s7,8
 6be:	4681                	li	a3,0
 6c0:	4629                	li	a2,10
 6c2:	000bb583          	ld	a1,0(s7)
 6c6:	855a                	mv	a0,s6
 6c8:	e49ff0ef          	jal	510 <printint>
        i += 1;
 6cc:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 6ce:	8ba6                	mv	s7,s1
      state = 0;
 6d0:	4981                	li	s3,0
 6d2:	b71d                	j	5f8 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6d4:	008b8493          	addi	s1,s7,8
 6d8:	4681                	li	a3,0
 6da:	4629                	li	a2,10
 6dc:	000bb583          	ld	a1,0(s7)
 6e0:	855a                	mv	a0,s6
 6e2:	e2fff0ef          	jal	510 <printint>
        i += 2;
 6e6:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 6e8:	8ba6                	mv	s7,s1
      state = 0;
 6ea:	4981                	li	s3,0
        i += 2;
 6ec:	b731                	j	5f8 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
 6ee:	008b8493          	addi	s1,s7,8
 6f2:	4681                	li	a3,0
 6f4:	4641                	li	a2,16
 6f6:	000be583          	lwu	a1,0(s7)
 6fa:	855a                	mv	a0,s6
 6fc:	e15ff0ef          	jal	510 <printint>
 700:	8ba6                	mv	s7,s1
      state = 0;
 702:	4981                	li	s3,0
 704:	bdd5                	j	5f8 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 706:	008b8493          	addi	s1,s7,8
 70a:	4681                	li	a3,0
 70c:	4641                	li	a2,16
 70e:	000bb583          	ld	a1,0(s7)
 712:	855a                	mv	a0,s6
 714:	dfdff0ef          	jal	510 <printint>
        i += 1;
 718:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 71a:	8ba6                	mv	s7,s1
      state = 0;
 71c:	4981                	li	s3,0
 71e:	bde9                	j	5f8 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 720:	008b8493          	addi	s1,s7,8
 724:	4681                	li	a3,0
 726:	4641                	li	a2,16
 728:	000bb583          	ld	a1,0(s7)
 72c:	855a                	mv	a0,s6
 72e:	de3ff0ef          	jal	510 <printint>
        i += 2;
 732:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 734:	8ba6                	mv	s7,s1
      state = 0;
 736:	4981                	li	s3,0
        i += 2;
 738:	b5c1                	j	5f8 <vprintf+0x44>
 73a:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
 73c:	008b8793          	addi	a5,s7,8
 740:	8cbe                	mv	s9,a5
 742:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 746:	03000593          	li	a1,48
 74a:	855a                	mv	a0,s6
 74c:	da7ff0ef          	jal	4f2 <putc>
  putc(fd, 'x');
 750:	07800593          	li	a1,120
 754:	855a                	mv	a0,s6
 756:	d9dff0ef          	jal	4f2 <putc>
 75a:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 75c:	00000b97          	auipc	s7,0x0
 760:	354b8b93          	addi	s7,s7,852 # ab0 <digits>
 764:	03c9d793          	srli	a5,s3,0x3c
 768:	97de                	add	a5,a5,s7
 76a:	0007c583          	lbu	a1,0(a5)
 76e:	855a                	mv	a0,s6
 770:	d83ff0ef          	jal	4f2 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 774:	0992                	slli	s3,s3,0x4
 776:	34fd                	addiw	s1,s1,-1
 778:	f4f5                	bnez	s1,764 <vprintf+0x1b0>
        printptr(fd, va_arg(ap, uint64));
 77a:	8be6                	mv	s7,s9
      state = 0;
 77c:	4981                	li	s3,0
 77e:	6ca2                	ld	s9,8(sp)
 780:	bda5                	j	5f8 <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
 782:	008b8493          	addi	s1,s7,8
 786:	000bc583          	lbu	a1,0(s7)
 78a:	855a                	mv	a0,s6
 78c:	d67ff0ef          	jal	4f2 <putc>
 790:	8ba6                	mv	s7,s1
      state = 0;
 792:	4981                	li	s3,0
 794:	b595                	j	5f8 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
 796:	008b8993          	addi	s3,s7,8
 79a:	000bb483          	ld	s1,0(s7)
 79e:	cc91                	beqz	s1,7ba <vprintf+0x206>
        for(; *s; s++)
 7a0:	0004c583          	lbu	a1,0(s1)
 7a4:	c985                	beqz	a1,7d4 <vprintf+0x220>
          putc(fd, *s);
 7a6:	855a                	mv	a0,s6
 7a8:	d4bff0ef          	jal	4f2 <putc>
        for(; *s; s++)
 7ac:	0485                	addi	s1,s1,1
 7ae:	0004c583          	lbu	a1,0(s1)
 7b2:	f9f5                	bnez	a1,7a6 <vprintf+0x1f2>
        if((s = va_arg(ap, char*)) == 0)
 7b4:	8bce                	mv	s7,s3
      state = 0;
 7b6:	4981                	li	s3,0
 7b8:	b581                	j	5f8 <vprintf+0x44>
          s = "(null)";
 7ba:	00000497          	auipc	s1,0x0
 7be:	2ee48493          	addi	s1,s1,750 # aa8 <malloc+0x152>
        for(; *s; s++)
 7c2:	02800593          	li	a1,40
 7c6:	b7c5                	j	7a6 <vprintf+0x1f2>
        putc(fd, '%');
 7c8:	85be                	mv	a1,a5
 7ca:	855a                	mv	a0,s6
 7cc:	d27ff0ef          	jal	4f2 <putc>
      state = 0;
 7d0:	4981                	li	s3,0
 7d2:	b51d                	j	5f8 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
 7d4:	8bce                	mv	s7,s3
      state = 0;
 7d6:	4981                	li	s3,0
 7d8:	b505                	j	5f8 <vprintf+0x44>
 7da:	6906                	ld	s2,64(sp)
 7dc:	79e2                	ld	s3,56(sp)
 7de:	7a42                	ld	s4,48(sp)
 7e0:	7aa2                	ld	s5,40(sp)
 7e2:	7b02                	ld	s6,32(sp)
 7e4:	6be2                	ld	s7,24(sp)
 7e6:	6c42                	ld	s8,16(sp)
    }
  }
}
 7e8:	60e6                	ld	ra,88(sp)
 7ea:	6446                	ld	s0,80(sp)
 7ec:	64a6                	ld	s1,72(sp)
 7ee:	6125                	addi	sp,sp,96
 7f0:	8082                	ret
      if(c0 == 'd'){
 7f2:	06400713          	li	a4,100
 7f6:	e4e78fe3          	beq	a5,a4,654 <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
 7fa:	f9478693          	addi	a3,a5,-108
 7fe:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
 802:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 804:	4701                	li	a4,0
      } else if(c0 == 'u'){
 806:	07500513          	li	a0,117
 80a:	e8a78ce3          	beq	a5,a0,6a2 <vprintf+0xee>
      } else if(c0 == 'l' && c1 == 'u'){
 80e:	f8b60513          	addi	a0,a2,-117
 812:	e119                	bnez	a0,818 <vprintf+0x264>
 814:	ea0693e3          	bnez	a3,6ba <vprintf+0x106>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 818:	f8b58513          	addi	a0,a1,-117
 81c:	e119                	bnez	a0,822 <vprintf+0x26e>
 81e:	ea071be3          	bnez	a4,6d4 <vprintf+0x120>
      } else if(c0 == 'x'){
 822:	07800513          	li	a0,120
 826:	eca784e3          	beq	a5,a0,6ee <vprintf+0x13a>
      } else if(c0 == 'l' && c1 == 'x'){
 82a:	f8860613          	addi	a2,a2,-120
 82e:	e219                	bnez	a2,834 <vprintf+0x280>
 830:	ec069be3          	bnez	a3,706 <vprintf+0x152>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 834:	f8858593          	addi	a1,a1,-120
 838:	e199                	bnez	a1,83e <vprintf+0x28a>
 83a:	ee0713e3          	bnez	a4,720 <vprintf+0x16c>
      } else if(c0 == 'p'){
 83e:	07000713          	li	a4,112
 842:	eee78ce3          	beq	a5,a4,73a <vprintf+0x186>
      } else if(c0 == 'c'){
 846:	06300713          	li	a4,99
 84a:	f2e78ce3          	beq	a5,a4,782 <vprintf+0x1ce>
      } else if(c0 == 's'){
 84e:	07300713          	li	a4,115
 852:	f4e782e3          	beq	a5,a4,796 <vprintf+0x1e2>
      } else if(c0 == '%'){
 856:	02500713          	li	a4,37
 85a:	f6e787e3          	beq	a5,a4,7c8 <vprintf+0x214>
        putc(fd, '%');
 85e:	02500593          	li	a1,37
 862:	855a                	mv	a0,s6
 864:	c8fff0ef          	jal	4f2 <putc>
        putc(fd, c0);
 868:	85a6                	mv	a1,s1
 86a:	855a                	mv	a0,s6
 86c:	c87ff0ef          	jal	4f2 <putc>
      state = 0;
 870:	4981                	li	s3,0
 872:	b359                	j	5f8 <vprintf+0x44>

0000000000000874 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 874:	715d                	addi	sp,sp,-80
 876:	ec06                	sd	ra,24(sp)
 878:	e822                	sd	s0,16(sp)
 87a:	1000                	addi	s0,sp,32
 87c:	e010                	sd	a2,0(s0)
 87e:	e414                	sd	a3,8(s0)
 880:	e818                	sd	a4,16(s0)
 882:	ec1c                	sd	a5,24(s0)
 884:	03043023          	sd	a6,32(s0)
 888:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 88c:	8622                	mv	a2,s0
 88e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 892:	d23ff0ef          	jal	5b4 <vprintf>
}
 896:	60e2                	ld	ra,24(sp)
 898:	6442                	ld	s0,16(sp)
 89a:	6161                	addi	sp,sp,80
 89c:	8082                	ret

000000000000089e <printf>:

void
printf(const char *fmt, ...)
{
 89e:	711d                	addi	sp,sp,-96
 8a0:	ec06                	sd	ra,24(sp)
 8a2:	e822                	sd	s0,16(sp)
 8a4:	1000                	addi	s0,sp,32
 8a6:	e40c                	sd	a1,8(s0)
 8a8:	e810                	sd	a2,16(s0)
 8aa:	ec14                	sd	a3,24(s0)
 8ac:	f018                	sd	a4,32(s0)
 8ae:	f41c                	sd	a5,40(s0)
 8b0:	03043823          	sd	a6,48(s0)
 8b4:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 8b8:	00840613          	addi	a2,s0,8
 8bc:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 8c0:	85aa                	mv	a1,a0
 8c2:	4505                	li	a0,1
 8c4:	cf1ff0ef          	jal	5b4 <vprintf>
}
 8c8:	60e2                	ld	ra,24(sp)
 8ca:	6442                	ld	s0,16(sp)
 8cc:	6125                	addi	sp,sp,96
 8ce:	8082                	ret

00000000000008d0 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 8d0:	1141                	addi	sp,sp,-16
 8d2:	e406                	sd	ra,8(sp)
 8d4:	e022                	sd	s0,0(sp)
 8d6:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 8d8:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8dc:	00000797          	auipc	a5,0x0
 8e0:	7247b783          	ld	a5,1828(a5) # 1000 <freep>
 8e4:	a039                	j	8f2 <free+0x22>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8e6:	6398                	ld	a4,0(a5)
 8e8:	00e7e463          	bltu	a5,a4,8f0 <free+0x20>
 8ec:	00e6ea63          	bltu	a3,a4,900 <free+0x30>
{
 8f0:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8f2:	fed7fae3          	bgeu	a5,a3,8e6 <free+0x16>
 8f6:	6398                	ld	a4,0(a5)
 8f8:	00e6e463          	bltu	a3,a4,900 <free+0x30>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8fc:	fee7eae3          	bltu	a5,a4,8f0 <free+0x20>
      break;
  if(bp + bp->s.size == p->s.ptr){
 900:	ff852583          	lw	a1,-8(a0)
 904:	6390                	ld	a2,0(a5)
 906:	02059813          	slli	a6,a1,0x20
 90a:	01c85713          	srli	a4,a6,0x1c
 90e:	9736                	add	a4,a4,a3
 910:	02e60563          	beq	a2,a4,93a <free+0x6a>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 914:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
 918:	4790                	lw	a2,8(a5)
 91a:	02061593          	slli	a1,a2,0x20
 91e:	01c5d713          	srli	a4,a1,0x1c
 922:	973e                	add	a4,a4,a5
 924:	02e68263          	beq	a3,a4,948 <free+0x78>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 928:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 92a:	00000717          	auipc	a4,0x0
 92e:	6cf73b23          	sd	a5,1750(a4) # 1000 <freep>
}
 932:	60a2                	ld	ra,8(sp)
 934:	6402                	ld	s0,0(sp)
 936:	0141                	addi	sp,sp,16
 938:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
 93a:	4618                	lw	a4,8(a2)
 93c:	9f2d                	addw	a4,a4,a1
 93e:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 942:	6398                	ld	a4,0(a5)
 944:	6310                	ld	a2,0(a4)
 946:	b7f9                	j	914 <free+0x44>
    p->s.size += bp->s.size;
 948:	ff852703          	lw	a4,-8(a0)
 94c:	9f31                	addw	a4,a4,a2
 94e:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 950:	ff053683          	ld	a3,-16(a0)
 954:	bfd1                	j	928 <free+0x58>

0000000000000956 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 956:	7139                	addi	sp,sp,-64
 958:	fc06                	sd	ra,56(sp)
 95a:	f822                	sd	s0,48(sp)
 95c:	f04a                	sd	s2,32(sp)
 95e:	ec4e                	sd	s3,24(sp)
 960:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 962:	02051993          	slli	s3,a0,0x20
 966:	0209d993          	srli	s3,s3,0x20
 96a:	09bd                	addi	s3,s3,15
 96c:	0049d993          	srli	s3,s3,0x4
 970:	2985                	addiw	s3,s3,1
 972:	894e                	mv	s2,s3
  if((prevp = freep) == 0){
 974:	00000517          	auipc	a0,0x0
 978:	68c53503          	ld	a0,1676(a0) # 1000 <freep>
 97c:	c905                	beqz	a0,9ac <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 97e:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 980:	4798                	lw	a4,8(a5)
 982:	09377663          	bgeu	a4,s3,a0e <malloc+0xb8>
 986:	f426                	sd	s1,40(sp)
 988:	e852                	sd	s4,16(sp)
 98a:	e456                	sd	s5,8(sp)
 98c:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 98e:	8a4e                	mv	s4,s3
 990:	6705                	lui	a4,0x1
 992:	00e9f363          	bgeu	s3,a4,998 <malloc+0x42>
 996:	6a05                	lui	s4,0x1
 998:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 99c:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 9a0:	00000497          	auipc	s1,0x0
 9a4:	66048493          	addi	s1,s1,1632 # 1000 <freep>
  if(p == SBRK_ERROR)
 9a8:	5afd                	li	s5,-1
 9aa:	a83d                	j	9e8 <malloc+0x92>
 9ac:	f426                	sd	s1,40(sp)
 9ae:	e852                	sd	s4,16(sp)
 9b0:	e456                	sd	s5,8(sp)
 9b2:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 9b4:	00000797          	auipc	a5,0x0
 9b8:	65c78793          	addi	a5,a5,1628 # 1010 <base>
 9bc:	00000717          	auipc	a4,0x0
 9c0:	64f73223          	sd	a5,1604(a4) # 1000 <freep>
 9c4:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 9c6:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
 9ca:	b7d1                	j	98e <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
 9cc:	6398                	ld	a4,0(a5)
 9ce:	e118                	sd	a4,0(a0)
 9d0:	a899                	j	a26 <malloc+0xd0>
  hp->s.size = nu;
 9d2:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 9d6:	0541                	addi	a0,a0,16
 9d8:	ef9ff0ef          	jal	8d0 <free>
  return freep;
 9dc:	6088                	ld	a0,0(s1)
      if((p = morecore(nunits)) == 0)
 9de:	c125                	beqz	a0,a3e <malloc+0xe8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 9e0:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 9e2:	4798                	lw	a4,8(a5)
 9e4:	03277163          	bgeu	a4,s2,a06 <malloc+0xb0>
    if(p == freep)
 9e8:	6098                	ld	a4,0(s1)
 9ea:	853e                	mv	a0,a5
 9ec:	fef71ae3          	bne	a4,a5,9e0 <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
 9f0:	8552                	mv	a0,s4
 9f2:	a2dff0ef          	jal	41e <sbrk>
  if(p == SBRK_ERROR)
 9f6:	fd551ee3          	bne	a0,s5,9d2 <malloc+0x7c>
        return 0;
 9fa:	4501                	li	a0,0
 9fc:	74a2                	ld	s1,40(sp)
 9fe:	6a42                	ld	s4,16(sp)
 a00:	6aa2                	ld	s5,8(sp)
 a02:	6b02                	ld	s6,0(sp)
 a04:	a03d                	j	a32 <malloc+0xdc>
 a06:	74a2                	ld	s1,40(sp)
 a08:	6a42                	ld	s4,16(sp)
 a0a:	6aa2                	ld	s5,8(sp)
 a0c:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 a0e:	fae90fe3          	beq	s2,a4,9cc <malloc+0x76>
        p->s.size -= nunits;
 a12:	4137073b          	subw	a4,a4,s3
 a16:	c798                	sw	a4,8(a5)
        p += p->s.size;
 a18:	02071693          	slli	a3,a4,0x20
 a1c:	01c6d713          	srli	a4,a3,0x1c
 a20:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 a22:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 a26:	00000717          	auipc	a4,0x0
 a2a:	5ca73d23          	sd	a0,1498(a4) # 1000 <freep>
      return (void*)(p + 1);
 a2e:	01078513          	addi	a0,a5,16
  }
}
 a32:	70e2                	ld	ra,56(sp)
 a34:	7442                	ld	s0,48(sp)
 a36:	7902                	ld	s2,32(sp)
 a38:	69e2                	ld	s3,24(sp)
 a3a:	6121                	addi	sp,sp,64
 a3c:	8082                	ret
 a3e:	74a2                	ld	s1,40(sp)
 a40:	6a42                	ld	s4,16(sp)
 a42:	6aa2                	ld	s5,8(sp)
 a44:	6b02                	ld	s6,0(sp)
 a46:	b7f5                	j	a32 <malloc+0xdc>
