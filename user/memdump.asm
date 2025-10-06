
user/_memdump:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <memdump>:

void
memdump(char *fmt, char *data)
{
  
  for (int i = 0; fmt[i]!='\0'; i++) {
   0:	00054783          	lbu	a5,0(a0)
   4:	0e078c63          	beqz	a5,fc <memdump+0xfc>
{
   8:	715d                	addi	sp,sp,-80
   a:	e486                	sd	ra,72(sp)
   c:	e0a2                	sd	s0,64(sp)
   e:	fc26                	sd	s1,56(sp)
  10:	f84a                	sd	s2,48(sp)
  12:	f44e                	sd	s3,40(sp)
  14:	f052                	sd	s4,32(sp)
  16:	ec56                	sd	s5,24(sp)
  18:	e85a                	sd	s6,16(sp)
  1a:	e45e                	sd	s7,8(sp)
  1c:	e062                	sd	s8,0(sp)
  1e:	0880                	addi	s0,sp,80
  20:	84ae                	mv	s1,a1
  22:	00150913          	addi	s2,a0,1

    switch (fmt[i]) {
  26:	02000a93          	li	s5,32
  2a:	00001997          	auipc	s3,0x1
  2e:	bfe98993          	addi	s3,s3,-1026 # c28 <malloc+0x1f8>
        data += sizeof(unsigned long);
        break;
      }
      case 'h': {
        short value = *(short*) data;
        printf("%d\n", value);
  32:	00001b17          	auipc	s6,0x1
  36:	afeb0b13          	addi	s6,s6,-1282 # b30 <malloc+0x100>
      }
      case 'S': {
        int j=0;

        while (data[j]!='\0') {
          printf("%c", data[j]);
  3a:	00001a17          	auipc	s4,0x1
  3e:	b16a0a13          	addi	s4,s4,-1258 # b50 <malloc+0x120>
  42:	a091                	j	86 <memdump+0x86>
        while (data[j]!='\0') {
  44:	0004c583          	lbu	a1,0(s1)
  48:	4b85                	li	s7,1
  4a:	4c01                	li	s8,0
  4c:	c999                	beqz	a1,62 <memdump+0x62>
          printf("%c", data[j]);
  4e:	8552                	mv	a0,s4
  50:	129000ef          	jal	978 <printf>
        while (data[j]!='\0') {
  54:	8c5e                	mv	s8,s7
  56:	0b85                	addi	s7,s7,1
  58:	017487b3          	add	a5,s1,s7
  5c:	fff7c583          	lbu	a1,-1(a5)
  60:	f5fd                	bnez	a1,4e <memdump+0x4e>
          j++;
        }
        printf("\n");
  62:	00001517          	auipc	a0,0x1
  66:	af650513          	addi	a0,a0,-1290 # b58 <malloc+0x128>
  6a:	10f000ef          	jal	978 <printf>
        data += j + 1; // +1 to skip the null terminator
  6e:	0c05                	addi	s8,s8,1
  70:	94e2                	add	s1,s1,s8
        break;
  72:	a031                	j	7e <memdump+0x7e>
        printf("%d\n", value);
  74:	408c                	lw	a1,0(s1)
  76:	855a                	mv	a0,s6
  78:	101000ef          	jal	978 <printf>
        data += sizeof(int);
  7c:	0491                	addi	s1,s1,4
  for (int i = 0; fmt[i]!='\0'; i++) {
  7e:	0905                	addi	s2,s2,1
  80:	fff94783          	lbu	a5,-1(s2)
  84:	c3a5                	beqz	a5,e4 <memdump+0xe4>
    switch (fmt[i]) {
  86:	fad7879b          	addiw	a5,a5,-83
  8a:	0ff7f713          	zext.b	a4,a5
  8e:	feeae8e3          	bltu	s5,a4,7e <memdump+0x7e>
  92:	00271793          	slli	a5,a4,0x2
  96:	97ce                	add	a5,a5,s3
  98:	439c                	lw	a5,0(a5)
  9a:	97ce                	add	a5,a5,s3
  9c:	8782                	jr	a5
        printf("%lx\n", value);
  9e:	608c                	ld	a1,0(s1)
  a0:	00001517          	auipc	a0,0x1
  a4:	a9850513          	addi	a0,a0,-1384 # b38 <malloc+0x108>
  a8:	0d1000ef          	jal	978 <printf>
        data += sizeof(unsigned long);
  ac:	04a1                	addi	s1,s1,8
        break;
  ae:	bfc1                	j	7e <memdump+0x7e>
        printf("%d\n", value);
  b0:	00049583          	lh	a1,0(s1)
  b4:	855a                	mv	a0,s6
  b6:	0c3000ef          	jal	978 <printf>
        data += sizeof(short);
  ba:	0489                	addi	s1,s1,2
        break;
  bc:	b7c9                	j	7e <memdump+0x7e>
        printf("%c\n", value);
  be:	0004c583          	lbu	a1,0(s1)
  c2:	00001517          	auipc	a0,0x1
  c6:	a7e50513          	addi	a0,a0,-1410 # b40 <malloc+0x110>
  ca:	0af000ef          	jal	978 <printf>
        data += sizeof(char);
  ce:	0485                	addi	s1,s1,1
        break;
  d0:	b77d                	j	7e <memdump+0x7e>
        printf("%s\n", value);
  d2:	608c                	ld	a1,0(s1)
  d4:	00001517          	auipc	a0,0x1
  d8:	a7450513          	addi	a0,a0,-1420 # b48 <malloc+0x118>
  dc:	09d000ef          	jal	978 <printf>
        data += sizeof(char*);
  e0:	04a1                	addi	s1,s1,8
        break;
  e2:	bf71                	j	7e <memdump+0x7e>
        break;
      }
    }
  }

}
  e4:	60a6                	ld	ra,72(sp)
  e6:	6406                	ld	s0,64(sp)
  e8:	74e2                	ld	s1,56(sp)
  ea:	7942                	ld	s2,48(sp)
  ec:	79a2                	ld	s3,40(sp)
  ee:	7a02                	ld	s4,32(sp)
  f0:	6ae2                	ld	s5,24(sp)
  f2:	6b42                	ld	s6,16(sp)
  f4:	6ba2                	ld	s7,8(sp)
  f6:	6c02                	ld	s8,0(sp)
  f8:	6161                	addi	sp,sp,80
  fa:	8082                	ret
  fc:	8082                	ret

00000000000000fe <main>:
{
  fe:	db010113          	addi	sp,sp,-592
 102:	24113423          	sd	ra,584(sp)
 106:	24813023          	sd	s0,576(sp)
 10a:	22913c23          	sd	s1,568(sp)
 10e:	23213823          	sd	s2,560(sp)
 112:	23313423          	sd	s3,552(sp)
 116:	23413023          	sd	s4,544(sp)
 11a:	21513c23          	sd	s5,536(sp)
 11e:	0c80                	addi	s0,sp,592
  if(argc == 1){
 120:	4785                	li	a5,1
 122:	00f50f63          	beq	a0,a5,140 <main+0x42>
 126:	8aae                	mv	s5,a1
  } else if(argc == 2){
 128:	4789                	li	a5,2
 12a:	0ef50f63          	beq	a0,a5,228 <main+0x12a>
    printf("Usage: memdump [format]\n");
 12e:	00001517          	auipc	a0,0x1
 132:	ad250513          	addi	a0,a0,-1326 # c00 <malloc+0x1d0>
 136:	043000ef          	jal	978 <printf>
    exit(1);
 13a:	4505                	li	a0,1
 13c:	3f0000ef          	jal	52c <exit>
    printf("Example 1:\n");
 140:	00001517          	auipc	a0,0x1
 144:	a2050513          	addi	a0,a0,-1504 # b60 <malloc+0x130>
 148:	031000ef          	jal	978 <printf>
    int a[2] = { 61810, 2025 };
 14c:	67bd                	lui	a5,0xf
 14e:	17278793          	addi	a5,a5,370 # f172 <base+0xe162>
 152:	daf42823          	sw	a5,-592(s0)
 156:	7e900793          	li	a5,2025
 15a:	daf42a23          	sw	a5,-588(s0)
    memdump("ii", (char*) a);
 15e:	db040593          	addi	a1,s0,-592
 162:	00001517          	auipc	a0,0x1
 166:	a0e50513          	addi	a0,a0,-1522 # b70 <malloc+0x140>
 16a:	e97ff0ef          	jal	0 <memdump>
    printf("Example 2:\n");
 16e:	00001517          	auipc	a0,0x1
 172:	a0a50513          	addi	a0,a0,-1526 # b78 <malloc+0x148>
 176:	003000ef          	jal	978 <printf>
    memdump("S", "a string");
 17a:	00001597          	auipc	a1,0x1
 17e:	a0e58593          	addi	a1,a1,-1522 # b88 <malloc+0x158>
 182:	00001517          	auipc	a0,0x1
 186:	a1650513          	addi	a0,a0,-1514 # b98 <malloc+0x168>
 18a:	e77ff0ef          	jal	0 <memdump>
    printf("Example 3:\n");
 18e:	00001517          	auipc	a0,0x1
 192:	a1250513          	addi	a0,a0,-1518 # ba0 <malloc+0x170>
 196:	7e2000ef          	jal	978 <printf>
    char *s = "another";
 19a:	00001797          	auipc	a5,0x1
 19e:	a1678793          	addi	a5,a5,-1514 # bb0 <malloc+0x180>
 1a2:	daf43c23          	sd	a5,-584(s0)
    memdump("s", (char *) &s);
 1a6:	db840593          	addi	a1,s0,-584
 1aa:	00001517          	auipc	a0,0x1
 1ae:	a0e50513          	addi	a0,a0,-1522 # bb8 <malloc+0x188>
 1b2:	e4fff0ef          	jal	0 <memdump>
    example.ptr = "hello";
 1b6:	00001797          	auipc	a5,0x1
 1ba:	a0a78793          	addi	a5,a5,-1526 # bc0 <malloc+0x190>
 1be:	dcf43023          	sd	a5,-576(s0)
    example.num1 = 1819438967;
 1c2:	6c7277b7          	lui	a5,0x6c727
 1c6:	f7778793          	addi	a5,a5,-137 # 6c726f77 <base+0x6c725f67>
 1ca:	dcf42423          	sw	a5,-568(s0)
    example.num2 = 100;
 1ce:	06400793          	li	a5,100
 1d2:	dcf41623          	sh	a5,-564(s0)
    example.byte = 'z';
 1d6:	07a00793          	li	a5,122
 1da:	dcf40723          	sb	a5,-562(s0)
    strcpy(example.bytes, "xyzzy");
 1de:	dc040493          	addi	s1,s0,-576
 1e2:	00001597          	auipc	a1,0x1
 1e6:	9e658593          	addi	a1,a1,-1562 # bc8 <malloc+0x198>
 1ea:	dcf40513          	addi	a0,s0,-561
 1ee:	098000ef          	jal	286 <strcpy>
    printf("Example 4:\n");
 1f2:	00001517          	auipc	a0,0x1
 1f6:	9de50513          	addi	a0,a0,-1570 # bd0 <malloc+0x1a0>
 1fa:	77e000ef          	jal	978 <printf>
    memdump("pihcS", (char*) &example);
 1fe:	85a6                	mv	a1,s1
 200:	00001517          	auipc	a0,0x1
 204:	9e050513          	addi	a0,a0,-1568 # be0 <malloc+0x1b0>
 208:	df9ff0ef          	jal	0 <memdump>
    printf("Example 5:\n");
 20c:	00001517          	auipc	a0,0x1
 210:	9dc50513          	addi	a0,a0,-1572 # be8 <malloc+0x1b8>
 214:	764000ef          	jal	978 <printf>
    memdump("sccccc", (char*) &example);
 218:	85a6                	mv	a1,s1
 21a:	00001517          	auipc	a0,0x1
 21e:	9de50513          	addi	a0,a0,-1570 # bf8 <malloc+0x1c8>
 222:	ddfff0ef          	jal	0 <memdump>
 226:	a0a1                	j	26e <main+0x170>
    memset(data, '\0', sizeof(data));
 228:	20000613          	li	a2,512
 22c:	4581                	li	a1,0
 22e:	dc040513          	addi	a0,s0,-576
 232:	0d0000ef          	jal	302 <memset>
    int n = 0;
 236:	4481                	li	s1,0
    while(n < sizeof(data)){
 238:	4601                	li	a2,0
      int nn = read(0, data + n, sizeof(data) - n);
 23a:	20000993          	li	s3,512
 23e:	dc040913          	addi	s2,s0,-576
    while(n < sizeof(data)){
 242:	1ff00a13          	li	s4,511
      int nn = read(0, data + n, sizeof(data) - n);
 246:	40c9863b          	subw	a2,s3,a2
 24a:	009905b3          	add	a1,s2,s1
 24e:	4501                	li	a0,0
 250:	2f4000ef          	jal	544 <read>
      if(nn <= 0)
 254:	00a05763          	blez	a0,262 <main+0x164>
      n += nn;
 258:	0095063b          	addw	a2,a0,s1
 25c:	84b2                	mv	s1,a2
    while(n < sizeof(data)){
 25e:	feca74e3          	bgeu	s4,a2,246 <main+0x148>
    memdump(argv[1], data);
 262:	dc040593          	addi	a1,s0,-576
 266:	008ab503          	ld	a0,8(s5)
 26a:	d97ff0ef          	jal	0 <memdump>
  exit(0);
 26e:	4501                	li	a0,0
 270:	2bc000ef          	jal	52c <exit>

0000000000000274 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start()
{
 274:	1141                	addi	sp,sp,-16
 276:	e406                	sd	ra,8(sp)
 278:	e022                	sd	s0,0(sp)
 27a:	0800                	addi	s0,sp,16
  extern int main();
  main();
 27c:	e83ff0ef          	jal	fe <main>
  exit(0);
 280:	4501                	li	a0,0
 282:	2aa000ef          	jal	52c <exit>

0000000000000286 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
 286:	1141                	addi	sp,sp,-16
 288:	e406                	sd	ra,8(sp)
 28a:	e022                	sd	s0,0(sp)
 28c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 28e:	87aa                	mv	a5,a0
 290:	0585                	addi	a1,a1,1
 292:	0785                	addi	a5,a5,1
 294:	fff5c703          	lbu	a4,-1(a1)
 298:	fee78fa3          	sb	a4,-1(a5)
 29c:	fb75                	bnez	a4,290 <strcpy+0xa>
    ;
  return os;
}
 29e:	60a2                	ld	ra,8(sp)
 2a0:	6402                	ld	s0,0(sp)
 2a2:	0141                	addi	sp,sp,16
 2a4:	8082                	ret

00000000000002a6 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 2a6:	1141                	addi	sp,sp,-16
 2a8:	e406                	sd	ra,8(sp)
 2aa:	e022                	sd	s0,0(sp)
 2ac:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 2ae:	00054783          	lbu	a5,0(a0)
 2b2:	cb91                	beqz	a5,2c6 <strcmp+0x20>
 2b4:	0005c703          	lbu	a4,0(a1)
 2b8:	00f71763          	bne	a4,a5,2c6 <strcmp+0x20>
    p++, q++;
 2bc:	0505                	addi	a0,a0,1
 2be:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 2c0:	00054783          	lbu	a5,0(a0)
 2c4:	fbe5                	bnez	a5,2b4 <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
 2c6:	0005c503          	lbu	a0,0(a1)
}
 2ca:	40a7853b          	subw	a0,a5,a0
 2ce:	60a2                	ld	ra,8(sp)
 2d0:	6402                	ld	s0,0(sp)
 2d2:	0141                	addi	sp,sp,16
 2d4:	8082                	ret

00000000000002d6 <strlen>:

uint
strlen(const char *s)
{
 2d6:	1141                	addi	sp,sp,-16
 2d8:	e406                	sd	ra,8(sp)
 2da:	e022                	sd	s0,0(sp)
 2dc:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 2de:	00054783          	lbu	a5,0(a0)
 2e2:	cf91                	beqz	a5,2fe <strlen+0x28>
 2e4:	00150793          	addi	a5,a0,1
 2e8:	86be                	mv	a3,a5
 2ea:	0785                	addi	a5,a5,1
 2ec:	fff7c703          	lbu	a4,-1(a5)
 2f0:	ff65                	bnez	a4,2e8 <strlen+0x12>
 2f2:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
 2f6:	60a2                	ld	ra,8(sp)
 2f8:	6402                	ld	s0,0(sp)
 2fa:	0141                	addi	sp,sp,16
 2fc:	8082                	ret
  for(n = 0; s[n]; n++)
 2fe:	4501                	li	a0,0
 300:	bfdd                	j	2f6 <strlen+0x20>

0000000000000302 <memset>:

void*
memset(void *dst, int c, uint n)
{
 302:	1141                	addi	sp,sp,-16
 304:	e406                	sd	ra,8(sp)
 306:	e022                	sd	s0,0(sp)
 308:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 30a:	ca19                	beqz	a2,320 <memset+0x1e>
 30c:	87aa                	mv	a5,a0
 30e:	1602                	slli	a2,a2,0x20
 310:	9201                	srli	a2,a2,0x20
 312:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 316:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 31a:	0785                	addi	a5,a5,1
 31c:	fee79de3          	bne	a5,a4,316 <memset+0x14>
  }
  return dst;
}
 320:	60a2                	ld	ra,8(sp)
 322:	6402                	ld	s0,0(sp)
 324:	0141                	addi	sp,sp,16
 326:	8082                	ret

0000000000000328 <strchr>:

char*
strchr(const char *s, char c)
{
 328:	1141                	addi	sp,sp,-16
 32a:	e406                	sd	ra,8(sp)
 32c:	e022                	sd	s0,0(sp)
 32e:	0800                	addi	s0,sp,16
  for(; *s; s++)
 330:	00054783          	lbu	a5,0(a0)
 334:	cf81                	beqz	a5,34c <strchr+0x24>
    if(*s == c)
 336:	00f58763          	beq	a1,a5,344 <strchr+0x1c>
  for(; *s; s++)
 33a:	0505                	addi	a0,a0,1
 33c:	00054783          	lbu	a5,0(a0)
 340:	fbfd                	bnez	a5,336 <strchr+0xe>
      return (char*)s;
  return 0;
 342:	4501                	li	a0,0
}
 344:	60a2                	ld	ra,8(sp)
 346:	6402                	ld	s0,0(sp)
 348:	0141                	addi	sp,sp,16
 34a:	8082                	ret
  return 0;
 34c:	4501                	li	a0,0
 34e:	bfdd                	j	344 <strchr+0x1c>

0000000000000350 <gets>:

char*
gets(char *buf, int max)
{
 350:	711d                	addi	sp,sp,-96
 352:	ec86                	sd	ra,88(sp)
 354:	e8a2                	sd	s0,80(sp)
 356:	e4a6                	sd	s1,72(sp)
 358:	e0ca                	sd	s2,64(sp)
 35a:	fc4e                	sd	s3,56(sp)
 35c:	f852                	sd	s4,48(sp)
 35e:	f456                	sd	s5,40(sp)
 360:	f05a                	sd	s6,32(sp)
 362:	ec5e                	sd	s7,24(sp)
 364:	e862                	sd	s8,16(sp)
 366:	1080                	addi	s0,sp,96
 368:	8baa                	mv	s7,a0
 36a:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 36c:	892a                	mv	s2,a0
 36e:	4481                	li	s1,0
    cc = read(0, &c, 1);
 370:	faf40b13          	addi	s6,s0,-81
 374:	4a85                	li	s5,1
  for(i=0; i+1 < max; ){
 376:	8c26                	mv	s8,s1
 378:	0014899b          	addiw	s3,s1,1
 37c:	84ce                	mv	s1,s3
 37e:	0349d463          	bge	s3,s4,3a6 <gets+0x56>
    cc = read(0, &c, 1);
 382:	8656                	mv	a2,s5
 384:	85da                	mv	a1,s6
 386:	4501                	li	a0,0
 388:	1bc000ef          	jal	544 <read>
    if(cc < 1)
 38c:	00a05d63          	blez	a0,3a6 <gets+0x56>
      break;
    buf[i++] = c;
 390:	faf44783          	lbu	a5,-81(s0)
 394:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 398:	0905                	addi	s2,s2,1
 39a:	ff678713          	addi	a4,a5,-10
 39e:	c319                	beqz	a4,3a4 <gets+0x54>
 3a0:	17cd                	addi	a5,a5,-13
 3a2:	fbf1                	bnez	a5,376 <gets+0x26>
    buf[i++] = c;
 3a4:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
 3a6:	9c5e                	add	s8,s8,s7
 3a8:	000c0023          	sb	zero,0(s8)
  return buf;
}
 3ac:	855e                	mv	a0,s7
 3ae:	60e6                	ld	ra,88(sp)
 3b0:	6446                	ld	s0,80(sp)
 3b2:	64a6                	ld	s1,72(sp)
 3b4:	6906                	ld	s2,64(sp)
 3b6:	79e2                	ld	s3,56(sp)
 3b8:	7a42                	ld	s4,48(sp)
 3ba:	7aa2                	ld	s5,40(sp)
 3bc:	7b02                	ld	s6,32(sp)
 3be:	6be2                	ld	s7,24(sp)
 3c0:	6c42                	ld	s8,16(sp)
 3c2:	6125                	addi	sp,sp,96
 3c4:	8082                	ret

00000000000003c6 <stat>:

int
stat(const char *n, struct stat *st)
{
 3c6:	1101                	addi	sp,sp,-32
 3c8:	ec06                	sd	ra,24(sp)
 3ca:	e822                	sd	s0,16(sp)
 3cc:	e04a                	sd	s2,0(sp)
 3ce:	1000                	addi	s0,sp,32
 3d0:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 3d2:	4581                	li	a1,0
 3d4:	198000ef          	jal	56c <open>
  if(fd < 0)
 3d8:	02054263          	bltz	a0,3fc <stat+0x36>
 3dc:	e426                	sd	s1,8(sp)
 3de:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 3e0:	85ca                	mv	a1,s2
 3e2:	1a2000ef          	jal	584 <fstat>
 3e6:	892a                	mv	s2,a0
  close(fd);
 3e8:	8526                	mv	a0,s1
 3ea:	16a000ef          	jal	554 <close>
  return r;
 3ee:	64a2                	ld	s1,8(sp)
}
 3f0:	854a                	mv	a0,s2
 3f2:	60e2                	ld	ra,24(sp)
 3f4:	6442                	ld	s0,16(sp)
 3f6:	6902                	ld	s2,0(sp)
 3f8:	6105                	addi	sp,sp,32
 3fa:	8082                	ret
    return -1;
 3fc:	57fd                	li	a5,-1
 3fe:	893e                	mv	s2,a5
 400:	bfc5                	j	3f0 <stat+0x2a>

0000000000000402 <atoi>:

int
atoi(const char *s)
{
 402:	1141                	addi	sp,sp,-16
 404:	e406                	sd	ra,8(sp)
 406:	e022                	sd	s0,0(sp)
 408:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 40a:	00054683          	lbu	a3,0(a0)
 40e:	fd06879b          	addiw	a5,a3,-48
 412:	0ff7f793          	zext.b	a5,a5
 416:	4625                	li	a2,9
 418:	02f66963          	bltu	a2,a5,44a <atoi+0x48>
 41c:	872a                	mv	a4,a0
  n = 0;
 41e:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
 420:	0705                	addi	a4,a4,1
 422:	0025179b          	slliw	a5,a0,0x2
 426:	9fa9                	addw	a5,a5,a0
 428:	0017979b          	slliw	a5,a5,0x1
 42c:	9fb5                	addw	a5,a5,a3
 42e:	fd07851b          	addiw	a0,a5,-48
  while('0' <= *s && *s <= '9')
 432:	00074683          	lbu	a3,0(a4)
 436:	fd06879b          	addiw	a5,a3,-48
 43a:	0ff7f793          	zext.b	a5,a5
 43e:	fef671e3          	bgeu	a2,a5,420 <atoi+0x1e>
  return n;
}
 442:	60a2                	ld	ra,8(sp)
 444:	6402                	ld	s0,0(sp)
 446:	0141                	addi	sp,sp,16
 448:	8082                	ret
  n = 0;
 44a:	4501                	li	a0,0
 44c:	bfdd                	j	442 <atoi+0x40>

000000000000044e <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 44e:	1141                	addi	sp,sp,-16
 450:	e406                	sd	ra,8(sp)
 452:	e022                	sd	s0,0(sp)
 454:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 456:	02b57563          	bgeu	a0,a1,480 <memmove+0x32>
    while(n-- > 0)
 45a:	00c05f63          	blez	a2,478 <memmove+0x2a>
 45e:	1602                	slli	a2,a2,0x20
 460:	9201                	srli	a2,a2,0x20
 462:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 466:	872a                	mv	a4,a0
      *dst++ = *src++;
 468:	0585                	addi	a1,a1,1
 46a:	0705                	addi	a4,a4,1
 46c:	fff5c683          	lbu	a3,-1(a1)
 470:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 474:	fee79ae3          	bne	a5,a4,468 <memmove+0x1a>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 478:	60a2                	ld	ra,8(sp)
 47a:	6402                	ld	s0,0(sp)
 47c:	0141                	addi	sp,sp,16
 47e:	8082                	ret
    while(n-- > 0)
 480:	fec05ce3          	blez	a2,478 <memmove+0x2a>
    dst += n;
 484:	00c50733          	add	a4,a0,a2
    src += n;
 488:	95b2                	add	a1,a1,a2
 48a:	fff6079b          	addiw	a5,a2,-1
 48e:	1782                	slli	a5,a5,0x20
 490:	9381                	srli	a5,a5,0x20
 492:	fff7c793          	not	a5,a5
 496:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 498:	15fd                	addi	a1,a1,-1
 49a:	177d                	addi	a4,a4,-1
 49c:	0005c683          	lbu	a3,0(a1)
 4a0:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 4a4:	fef71ae3          	bne	a4,a5,498 <memmove+0x4a>
 4a8:	bfc1                	j	478 <memmove+0x2a>

00000000000004aa <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 4aa:	1141                	addi	sp,sp,-16
 4ac:	e406                	sd	ra,8(sp)
 4ae:	e022                	sd	s0,0(sp)
 4b0:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 4b2:	c61d                	beqz	a2,4e0 <memcmp+0x36>
 4b4:	1602                	slli	a2,a2,0x20
 4b6:	9201                	srli	a2,a2,0x20
 4b8:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
 4bc:	00054783          	lbu	a5,0(a0)
 4c0:	0005c703          	lbu	a4,0(a1)
 4c4:	00e79863          	bne	a5,a4,4d4 <memcmp+0x2a>
      return *p1 - *p2;
    }
    p1++;
 4c8:	0505                	addi	a0,a0,1
    p2++;
 4ca:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 4cc:	fed518e3          	bne	a0,a3,4bc <memcmp+0x12>
  }
  return 0;
 4d0:	4501                	li	a0,0
 4d2:	a019                	j	4d8 <memcmp+0x2e>
      return *p1 - *p2;
 4d4:	40e7853b          	subw	a0,a5,a4
}
 4d8:	60a2                	ld	ra,8(sp)
 4da:	6402                	ld	s0,0(sp)
 4dc:	0141                	addi	sp,sp,16
 4de:	8082                	ret
  return 0;
 4e0:	4501                	li	a0,0
 4e2:	bfdd                	j	4d8 <memcmp+0x2e>

00000000000004e4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 4e4:	1141                	addi	sp,sp,-16
 4e6:	e406                	sd	ra,8(sp)
 4e8:	e022                	sd	s0,0(sp)
 4ea:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 4ec:	f63ff0ef          	jal	44e <memmove>
}
 4f0:	60a2                	ld	ra,8(sp)
 4f2:	6402                	ld	s0,0(sp)
 4f4:	0141                	addi	sp,sp,16
 4f6:	8082                	ret

00000000000004f8 <sbrk>:

char *
sbrk(int n) {
 4f8:	1141                	addi	sp,sp,-16
 4fa:	e406                	sd	ra,8(sp)
 4fc:	e022                	sd	s0,0(sp)
 4fe:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 500:	4585                	li	a1,1
 502:	0b2000ef          	jal	5b4 <sys_sbrk>
}
 506:	60a2                	ld	ra,8(sp)
 508:	6402                	ld	s0,0(sp)
 50a:	0141                	addi	sp,sp,16
 50c:	8082                	ret

000000000000050e <sbrklazy>:

char *
sbrklazy(int n) {
 50e:	1141                	addi	sp,sp,-16
 510:	e406                	sd	ra,8(sp)
 512:	e022                	sd	s0,0(sp)
 514:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 516:	4589                	li	a1,2
 518:	09c000ef          	jal	5b4 <sys_sbrk>
}
 51c:	60a2                	ld	ra,8(sp)
 51e:	6402                	ld	s0,0(sp)
 520:	0141                	addi	sp,sp,16
 522:	8082                	ret

0000000000000524 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 524:	4885                	li	a7,1
 ecall
 526:	00000073          	ecall
 ret
 52a:	8082                	ret

000000000000052c <exit>:
.global exit
exit:
 li a7, SYS_exit
 52c:	4889                	li	a7,2
 ecall
 52e:	00000073          	ecall
 ret
 532:	8082                	ret

0000000000000534 <wait>:
.global wait
wait:
 li a7, SYS_wait
 534:	488d                	li	a7,3
 ecall
 536:	00000073          	ecall
 ret
 53a:	8082                	ret

000000000000053c <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 53c:	4891                	li	a7,4
 ecall
 53e:	00000073          	ecall
 ret
 542:	8082                	ret

0000000000000544 <read>:
.global read
read:
 li a7, SYS_read
 544:	4895                	li	a7,5
 ecall
 546:	00000073          	ecall
 ret
 54a:	8082                	ret

000000000000054c <write>:
.global write
write:
 li a7, SYS_write
 54c:	48c1                	li	a7,16
 ecall
 54e:	00000073          	ecall
 ret
 552:	8082                	ret

0000000000000554 <close>:
.global close
close:
 li a7, SYS_close
 554:	48d5                	li	a7,21
 ecall
 556:	00000073          	ecall
 ret
 55a:	8082                	ret

000000000000055c <kill>:
.global kill
kill:
 li a7, SYS_kill
 55c:	4899                	li	a7,6
 ecall
 55e:	00000073          	ecall
 ret
 562:	8082                	ret

0000000000000564 <exec>:
.global exec
exec:
 li a7, SYS_exec
 564:	489d                	li	a7,7
 ecall
 566:	00000073          	ecall
 ret
 56a:	8082                	ret

000000000000056c <open>:
.global open
open:
 li a7, SYS_open
 56c:	48bd                	li	a7,15
 ecall
 56e:	00000073          	ecall
 ret
 572:	8082                	ret

0000000000000574 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 574:	48c5                	li	a7,17
 ecall
 576:	00000073          	ecall
 ret
 57a:	8082                	ret

000000000000057c <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 57c:	48c9                	li	a7,18
 ecall
 57e:	00000073          	ecall
 ret
 582:	8082                	ret

0000000000000584 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 584:	48a1                	li	a7,8
 ecall
 586:	00000073          	ecall
 ret
 58a:	8082                	ret

000000000000058c <link>:
.global link
link:
 li a7, SYS_link
 58c:	48cd                	li	a7,19
 ecall
 58e:	00000073          	ecall
 ret
 592:	8082                	ret

0000000000000594 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 594:	48d1                	li	a7,20
 ecall
 596:	00000073          	ecall
 ret
 59a:	8082                	ret

000000000000059c <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 59c:	48a5                	li	a7,9
 ecall
 59e:	00000073          	ecall
 ret
 5a2:	8082                	ret

00000000000005a4 <dup>:
.global dup
dup:
 li a7, SYS_dup
 5a4:	48a9                	li	a7,10
 ecall
 5a6:	00000073          	ecall
 ret
 5aa:	8082                	ret

00000000000005ac <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 5ac:	48ad                	li	a7,11
 ecall
 5ae:	00000073          	ecall
 ret
 5b2:	8082                	ret

00000000000005b4 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 5b4:	48b1                	li	a7,12
 ecall
 5b6:	00000073          	ecall
 ret
 5ba:	8082                	ret

00000000000005bc <pause>:
.global pause
pause:
 li a7, SYS_pause
 5bc:	48b5                	li	a7,13
 ecall
 5be:	00000073          	ecall
 ret
 5c2:	8082                	ret

00000000000005c4 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 5c4:	48b9                	li	a7,14
 ecall
 5c6:	00000073          	ecall
 ret
 5ca:	8082                	ret

00000000000005cc <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 5cc:	1101                	addi	sp,sp,-32
 5ce:	ec06                	sd	ra,24(sp)
 5d0:	e822                	sd	s0,16(sp)
 5d2:	1000                	addi	s0,sp,32
 5d4:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 5d8:	4605                	li	a2,1
 5da:	fef40593          	addi	a1,s0,-17
 5de:	f6fff0ef          	jal	54c <write>
}
 5e2:	60e2                	ld	ra,24(sp)
 5e4:	6442                	ld	s0,16(sp)
 5e6:	6105                	addi	sp,sp,32
 5e8:	8082                	ret

00000000000005ea <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 5ea:	715d                	addi	sp,sp,-80
 5ec:	e486                	sd	ra,72(sp)
 5ee:	e0a2                	sd	s0,64(sp)
 5f0:	f84a                	sd	s2,48(sp)
 5f2:	f44e                	sd	s3,40(sp)
 5f4:	0880                	addi	s0,sp,80
 5f6:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 5f8:	cac1                	beqz	a3,688 <printint+0x9e>
 5fa:	0805d763          	bgez	a1,688 <printint+0x9e>
    neg = 1;
    x = -xx;
 5fe:	40b005bb          	negw	a1,a1
    neg = 1;
 602:	4305                	li	t1,1
  } else {
    x = xx;
  }

  i = 0;
 604:	fb840993          	addi	s3,s0,-72
  neg = 0;
 608:	86ce                	mv	a3,s3
  i = 0;
 60a:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
 60c:	00000817          	auipc	a6,0x0
 610:	6a480813          	addi	a6,a6,1700 # cb0 <digits>
 614:	88ba                	mv	a7,a4
 616:	0017051b          	addiw	a0,a4,1
 61a:	872a                	mv	a4,a0
 61c:	02c5f7bb          	remuw	a5,a1,a2
 620:	1782                	slli	a5,a5,0x20
 622:	9381                	srli	a5,a5,0x20
 624:	97c2                	add	a5,a5,a6
 626:	0007c783          	lbu	a5,0(a5)
 62a:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 62e:	87ae                	mv	a5,a1
 630:	02c5d5bb          	divuw	a1,a1,a2
 634:	0685                	addi	a3,a3,1
 636:	fcc7ffe3          	bgeu	a5,a2,614 <printint+0x2a>
  if(neg)
 63a:	00030c63          	beqz	t1,652 <printint+0x68>
    buf[i++] = '-';
 63e:	fd050793          	addi	a5,a0,-48
 642:	00878533          	add	a0,a5,s0
 646:	02d00793          	li	a5,45
 64a:	fef50423          	sb	a5,-24(a0)
 64e:	0028871b          	addiw	a4,a7,2

  while(--i >= 0)
 652:	02e05563          	blez	a4,67c <printint+0x92>
 656:	fc26                	sd	s1,56(sp)
 658:	377d                	addiw	a4,a4,-1
 65a:	00e984b3          	add	s1,s3,a4
 65e:	19fd                	addi	s3,s3,-1
 660:	99ba                	add	s3,s3,a4
 662:	1702                	slli	a4,a4,0x20
 664:	9301                	srli	a4,a4,0x20
 666:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 66a:	0004c583          	lbu	a1,0(s1)
 66e:	854a                	mv	a0,s2
 670:	f5dff0ef          	jal	5cc <putc>
  while(--i >= 0)
 674:	14fd                	addi	s1,s1,-1
 676:	ff349ae3          	bne	s1,s3,66a <printint+0x80>
 67a:	74e2                	ld	s1,56(sp)
}
 67c:	60a6                	ld	ra,72(sp)
 67e:	6406                	ld	s0,64(sp)
 680:	7942                	ld	s2,48(sp)
 682:	79a2                	ld	s3,40(sp)
 684:	6161                	addi	sp,sp,80
 686:	8082                	ret
    x = xx;
 688:	2581                	sext.w	a1,a1
  neg = 0;
 68a:	4301                	li	t1,0
 68c:	bfa5                	j	604 <printint+0x1a>

000000000000068e <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 68e:	711d                	addi	sp,sp,-96
 690:	ec86                	sd	ra,88(sp)
 692:	e8a2                	sd	s0,80(sp)
 694:	e4a6                	sd	s1,72(sp)
 696:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 698:	0005c483          	lbu	s1,0(a1)
 69c:	22048363          	beqz	s1,8c2 <vprintf+0x234>
 6a0:	e0ca                	sd	s2,64(sp)
 6a2:	fc4e                	sd	s3,56(sp)
 6a4:	f852                	sd	s4,48(sp)
 6a6:	f456                	sd	s5,40(sp)
 6a8:	f05a                	sd	s6,32(sp)
 6aa:	ec5e                	sd	s7,24(sp)
 6ac:	e862                	sd	s8,16(sp)
 6ae:	8b2a                	mv	s6,a0
 6b0:	8a2e                	mv	s4,a1
 6b2:	8bb2                	mv	s7,a2
  state = 0;
 6b4:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
 6b6:	4901                	li	s2,0
 6b8:	4701                	li	a4,0
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
 6ba:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
 6be:	06400c13          	li	s8,100
 6c2:	a00d                	j	6e4 <vprintf+0x56>
        putc(fd, c0);
 6c4:	85a6                	mv	a1,s1
 6c6:	855a                	mv	a0,s6
 6c8:	f05ff0ef          	jal	5cc <putc>
 6cc:	a019                	j	6d2 <vprintf+0x44>
    } else if(state == '%'){
 6ce:	03598363          	beq	s3,s5,6f4 <vprintf+0x66>
  for(i = 0; fmt[i]; i++){
 6d2:	0019079b          	addiw	a5,s2,1
 6d6:	893e                	mv	s2,a5
 6d8:	873e                	mv	a4,a5
 6da:	97d2                	add	a5,a5,s4
 6dc:	0007c483          	lbu	s1,0(a5)
 6e0:	1c048a63          	beqz	s1,8b4 <vprintf+0x226>
    c0 = fmt[i] & 0xff;
 6e4:	0004879b          	sext.w	a5,s1
    if(state == 0){
 6e8:	fe0993e3          	bnez	s3,6ce <vprintf+0x40>
      if(c0 == '%'){
 6ec:	fd579ce3          	bne	a5,s5,6c4 <vprintf+0x36>
        state = '%';
 6f0:	89be                	mv	s3,a5
 6f2:	b7c5                	j	6d2 <vprintf+0x44>
      if(c0) c1 = fmt[i+1] & 0xff;
 6f4:	00ea06b3          	add	a3,s4,a4
 6f8:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
 6fc:	1c060863          	beqz	a2,8cc <vprintf+0x23e>
      if(c0 == 'd'){
 700:	03878763          	beq	a5,s8,72e <vprintf+0xa0>
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
 704:	f9478693          	addi	a3,a5,-108
 708:	0016b693          	seqz	a3,a3
 70c:	f9c60593          	addi	a1,a2,-100
 710:	e99d                	bnez	a1,746 <vprintf+0xb8>
 712:	ca95                	beqz	a3,746 <vprintf+0xb8>
        printint(fd, va_arg(ap, uint64), 10, 1);
 714:	008b8493          	addi	s1,s7,8
 718:	4685                	li	a3,1
 71a:	4629                	li	a2,10
 71c:	000bb583          	ld	a1,0(s7)
 720:	855a                	mv	a0,s6
 722:	ec9ff0ef          	jal	5ea <printint>
        i += 1;
 726:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 728:	8ba6                	mv	s7,s1
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 72a:	4981                	li	s3,0
 72c:	b75d                	j	6d2 <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
 72e:	008b8493          	addi	s1,s7,8
 732:	4685                	li	a3,1
 734:	4629                	li	a2,10
 736:	000ba583          	lw	a1,0(s7)
 73a:	855a                	mv	a0,s6
 73c:	eafff0ef          	jal	5ea <printint>
 740:	8ba6                	mv	s7,s1
      state = 0;
 742:	4981                	li	s3,0
 744:	b779                	j	6d2 <vprintf+0x44>
      if(c1) c2 = fmt[i+2] & 0xff;
 746:	9752                	add	a4,a4,s4
 748:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 74c:	f9460713          	addi	a4,a2,-108
 750:	00173713          	seqz	a4,a4
 754:	8f75                	and	a4,a4,a3
 756:	f9c58513          	addi	a0,a1,-100
 75a:	18051363          	bnez	a0,8e0 <vprintf+0x252>
 75e:	18070163          	beqz	a4,8e0 <vprintf+0x252>
        printint(fd, va_arg(ap, uint64), 10, 1);
 762:	008b8493          	addi	s1,s7,8
 766:	4685                	li	a3,1
 768:	4629                	li	a2,10
 76a:	000bb583          	ld	a1,0(s7)
 76e:	855a                	mv	a0,s6
 770:	e7bff0ef          	jal	5ea <printint>
        i += 2;
 774:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 776:	8ba6                	mv	s7,s1
      state = 0;
 778:	4981                	li	s3,0
        i += 2;
 77a:	bfa1                	j	6d2 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
 77c:	008b8493          	addi	s1,s7,8
 780:	4681                	li	a3,0
 782:	4629                	li	a2,10
 784:	000be583          	lwu	a1,0(s7)
 788:	855a                	mv	a0,s6
 78a:	e61ff0ef          	jal	5ea <printint>
 78e:	8ba6                	mv	s7,s1
      state = 0;
 790:	4981                	li	s3,0
 792:	b781                	j	6d2 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 794:	008b8493          	addi	s1,s7,8
 798:	4681                	li	a3,0
 79a:	4629                	li	a2,10
 79c:	000bb583          	ld	a1,0(s7)
 7a0:	855a                	mv	a0,s6
 7a2:	e49ff0ef          	jal	5ea <printint>
        i += 1;
 7a6:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 7a8:	8ba6                	mv	s7,s1
      state = 0;
 7aa:	4981                	li	s3,0
 7ac:	b71d                	j	6d2 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 7ae:	008b8493          	addi	s1,s7,8
 7b2:	4681                	li	a3,0
 7b4:	4629                	li	a2,10
 7b6:	000bb583          	ld	a1,0(s7)
 7ba:	855a                	mv	a0,s6
 7bc:	e2fff0ef          	jal	5ea <printint>
        i += 2;
 7c0:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 7c2:	8ba6                	mv	s7,s1
      state = 0;
 7c4:	4981                	li	s3,0
        i += 2;
 7c6:	b731                	j	6d2 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
 7c8:	008b8493          	addi	s1,s7,8
 7cc:	4681                	li	a3,0
 7ce:	4641                	li	a2,16
 7d0:	000be583          	lwu	a1,0(s7)
 7d4:	855a                	mv	a0,s6
 7d6:	e15ff0ef          	jal	5ea <printint>
 7da:	8ba6                	mv	s7,s1
      state = 0;
 7dc:	4981                	li	s3,0
 7de:	bdd5                	j	6d2 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 7e0:	008b8493          	addi	s1,s7,8
 7e4:	4681                	li	a3,0
 7e6:	4641                	li	a2,16
 7e8:	000bb583          	ld	a1,0(s7)
 7ec:	855a                	mv	a0,s6
 7ee:	dfdff0ef          	jal	5ea <printint>
        i += 1;
 7f2:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 7f4:	8ba6                	mv	s7,s1
      state = 0;
 7f6:	4981                	li	s3,0
 7f8:	bde9                	j	6d2 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 7fa:	008b8493          	addi	s1,s7,8
 7fe:	4681                	li	a3,0
 800:	4641                	li	a2,16
 802:	000bb583          	ld	a1,0(s7)
 806:	855a                	mv	a0,s6
 808:	de3ff0ef          	jal	5ea <printint>
        i += 2;
 80c:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 80e:	8ba6                	mv	s7,s1
      state = 0;
 810:	4981                	li	s3,0
        i += 2;
 812:	b5c1                	j	6d2 <vprintf+0x44>
 814:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
 816:	008b8793          	addi	a5,s7,8
 81a:	8cbe                	mv	s9,a5
 81c:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 820:	03000593          	li	a1,48
 824:	855a                	mv	a0,s6
 826:	da7ff0ef          	jal	5cc <putc>
  putc(fd, 'x');
 82a:	07800593          	li	a1,120
 82e:	855a                	mv	a0,s6
 830:	d9dff0ef          	jal	5cc <putc>
 834:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 836:	00000b97          	auipc	s7,0x0
 83a:	47ab8b93          	addi	s7,s7,1146 # cb0 <digits>
 83e:	03c9d793          	srli	a5,s3,0x3c
 842:	97de                	add	a5,a5,s7
 844:	0007c583          	lbu	a1,0(a5)
 848:	855a                	mv	a0,s6
 84a:	d83ff0ef          	jal	5cc <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 84e:	0992                	slli	s3,s3,0x4
 850:	34fd                	addiw	s1,s1,-1
 852:	f4f5                	bnez	s1,83e <vprintf+0x1b0>
        printptr(fd, va_arg(ap, uint64));
 854:	8be6                	mv	s7,s9
      state = 0;
 856:	4981                	li	s3,0
 858:	6ca2                	ld	s9,8(sp)
 85a:	bda5                	j	6d2 <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
 85c:	008b8493          	addi	s1,s7,8
 860:	000bc583          	lbu	a1,0(s7)
 864:	855a                	mv	a0,s6
 866:	d67ff0ef          	jal	5cc <putc>
 86a:	8ba6                	mv	s7,s1
      state = 0;
 86c:	4981                	li	s3,0
 86e:	b595                	j	6d2 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
 870:	008b8993          	addi	s3,s7,8
 874:	000bb483          	ld	s1,0(s7)
 878:	cc91                	beqz	s1,894 <vprintf+0x206>
        for(; *s; s++)
 87a:	0004c583          	lbu	a1,0(s1)
 87e:	c985                	beqz	a1,8ae <vprintf+0x220>
          putc(fd, *s);
 880:	855a                	mv	a0,s6
 882:	d4bff0ef          	jal	5cc <putc>
        for(; *s; s++)
 886:	0485                	addi	s1,s1,1
 888:	0004c583          	lbu	a1,0(s1)
 88c:	f9f5                	bnez	a1,880 <vprintf+0x1f2>
        if((s = va_arg(ap, char*)) == 0)
 88e:	8bce                	mv	s7,s3
      state = 0;
 890:	4981                	li	s3,0
 892:	b581                	j	6d2 <vprintf+0x44>
          s = "(null)";
 894:	00000497          	auipc	s1,0x0
 898:	38c48493          	addi	s1,s1,908 # c20 <malloc+0x1f0>
        for(; *s; s++)
 89c:	02800593          	li	a1,40
 8a0:	b7c5                	j	880 <vprintf+0x1f2>
        putc(fd, '%');
 8a2:	85be                	mv	a1,a5
 8a4:	855a                	mv	a0,s6
 8a6:	d27ff0ef          	jal	5cc <putc>
      state = 0;
 8aa:	4981                	li	s3,0
 8ac:	b51d                	j	6d2 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
 8ae:	8bce                	mv	s7,s3
      state = 0;
 8b0:	4981                	li	s3,0
 8b2:	b505                	j	6d2 <vprintf+0x44>
 8b4:	6906                	ld	s2,64(sp)
 8b6:	79e2                	ld	s3,56(sp)
 8b8:	7a42                	ld	s4,48(sp)
 8ba:	7aa2                	ld	s5,40(sp)
 8bc:	7b02                	ld	s6,32(sp)
 8be:	6be2                	ld	s7,24(sp)
 8c0:	6c42                	ld	s8,16(sp)
    }
  }
}
 8c2:	60e6                	ld	ra,88(sp)
 8c4:	6446                	ld	s0,80(sp)
 8c6:	64a6                	ld	s1,72(sp)
 8c8:	6125                	addi	sp,sp,96
 8ca:	8082                	ret
      if(c0 == 'd'){
 8cc:	06400713          	li	a4,100
 8d0:	e4e78fe3          	beq	a5,a4,72e <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
 8d4:	f9478693          	addi	a3,a5,-108
 8d8:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
 8dc:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 8de:	4701                	li	a4,0
      } else if(c0 == 'u'){
 8e0:	07500513          	li	a0,117
 8e4:	e8a78ce3          	beq	a5,a0,77c <vprintf+0xee>
      } else if(c0 == 'l' && c1 == 'u'){
 8e8:	f8b60513          	addi	a0,a2,-117
 8ec:	e119                	bnez	a0,8f2 <vprintf+0x264>
 8ee:	ea0693e3          	bnez	a3,794 <vprintf+0x106>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 8f2:	f8b58513          	addi	a0,a1,-117
 8f6:	e119                	bnez	a0,8fc <vprintf+0x26e>
 8f8:	ea071be3          	bnez	a4,7ae <vprintf+0x120>
      } else if(c0 == 'x'){
 8fc:	07800513          	li	a0,120
 900:	eca784e3          	beq	a5,a0,7c8 <vprintf+0x13a>
      } else if(c0 == 'l' && c1 == 'x'){
 904:	f8860613          	addi	a2,a2,-120
 908:	e219                	bnez	a2,90e <vprintf+0x280>
 90a:	ec069be3          	bnez	a3,7e0 <vprintf+0x152>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 90e:	f8858593          	addi	a1,a1,-120
 912:	e199                	bnez	a1,918 <vprintf+0x28a>
 914:	ee0713e3          	bnez	a4,7fa <vprintf+0x16c>
      } else if(c0 == 'p'){
 918:	07000713          	li	a4,112
 91c:	eee78ce3          	beq	a5,a4,814 <vprintf+0x186>
      } else if(c0 == 'c'){
 920:	06300713          	li	a4,99
 924:	f2e78ce3          	beq	a5,a4,85c <vprintf+0x1ce>
      } else if(c0 == 's'){
 928:	07300713          	li	a4,115
 92c:	f4e782e3          	beq	a5,a4,870 <vprintf+0x1e2>
      } else if(c0 == '%'){
 930:	02500713          	li	a4,37
 934:	f6e787e3          	beq	a5,a4,8a2 <vprintf+0x214>
        putc(fd, '%');
 938:	02500593          	li	a1,37
 93c:	855a                	mv	a0,s6
 93e:	c8fff0ef          	jal	5cc <putc>
        putc(fd, c0);
 942:	85a6                	mv	a1,s1
 944:	855a                	mv	a0,s6
 946:	c87ff0ef          	jal	5cc <putc>
      state = 0;
 94a:	4981                	li	s3,0
 94c:	b359                	j	6d2 <vprintf+0x44>

000000000000094e <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 94e:	715d                	addi	sp,sp,-80
 950:	ec06                	sd	ra,24(sp)
 952:	e822                	sd	s0,16(sp)
 954:	1000                	addi	s0,sp,32
 956:	e010                	sd	a2,0(s0)
 958:	e414                	sd	a3,8(s0)
 95a:	e818                	sd	a4,16(s0)
 95c:	ec1c                	sd	a5,24(s0)
 95e:	03043023          	sd	a6,32(s0)
 962:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 966:	8622                	mv	a2,s0
 968:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 96c:	d23ff0ef          	jal	68e <vprintf>
}
 970:	60e2                	ld	ra,24(sp)
 972:	6442                	ld	s0,16(sp)
 974:	6161                	addi	sp,sp,80
 976:	8082                	ret

0000000000000978 <printf>:

void
printf(const char *fmt, ...)
{
 978:	711d                	addi	sp,sp,-96
 97a:	ec06                	sd	ra,24(sp)
 97c:	e822                	sd	s0,16(sp)
 97e:	1000                	addi	s0,sp,32
 980:	e40c                	sd	a1,8(s0)
 982:	e810                	sd	a2,16(s0)
 984:	ec14                	sd	a3,24(s0)
 986:	f018                	sd	a4,32(s0)
 988:	f41c                	sd	a5,40(s0)
 98a:	03043823          	sd	a6,48(s0)
 98e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 992:	00840613          	addi	a2,s0,8
 996:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 99a:	85aa                	mv	a1,a0
 99c:	4505                	li	a0,1
 99e:	cf1ff0ef          	jal	68e <vprintf>
}
 9a2:	60e2                	ld	ra,24(sp)
 9a4:	6442                	ld	s0,16(sp)
 9a6:	6125                	addi	sp,sp,96
 9a8:	8082                	ret

00000000000009aa <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 9aa:	1141                	addi	sp,sp,-16
 9ac:	e406                	sd	ra,8(sp)
 9ae:	e022                	sd	s0,0(sp)
 9b0:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 9b2:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9b6:	00000797          	auipc	a5,0x0
 9ba:	64a7b783          	ld	a5,1610(a5) # 1000 <freep>
 9be:	a039                	j	9cc <free+0x22>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9c0:	6398                	ld	a4,0(a5)
 9c2:	00e7e463          	bltu	a5,a4,9ca <free+0x20>
 9c6:	00e6ea63          	bltu	a3,a4,9da <free+0x30>
{
 9ca:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 9cc:	fed7fae3          	bgeu	a5,a3,9c0 <free+0x16>
 9d0:	6398                	ld	a4,0(a5)
 9d2:	00e6e463          	bltu	a3,a4,9da <free+0x30>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9d6:	fee7eae3          	bltu	a5,a4,9ca <free+0x20>
      break;
  if(bp + bp->s.size == p->s.ptr){
 9da:	ff852583          	lw	a1,-8(a0)
 9de:	6390                	ld	a2,0(a5)
 9e0:	02059813          	slli	a6,a1,0x20
 9e4:	01c85713          	srli	a4,a6,0x1c
 9e8:	9736                	add	a4,a4,a3
 9ea:	02e60563          	beq	a2,a4,a14 <free+0x6a>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 9ee:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
 9f2:	4790                	lw	a2,8(a5)
 9f4:	02061593          	slli	a1,a2,0x20
 9f8:	01c5d713          	srli	a4,a1,0x1c
 9fc:	973e                	add	a4,a4,a5
 9fe:	02e68263          	beq	a3,a4,a22 <free+0x78>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 a02:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 a04:	00000717          	auipc	a4,0x0
 a08:	5ef73e23          	sd	a5,1532(a4) # 1000 <freep>
}
 a0c:	60a2                	ld	ra,8(sp)
 a0e:	6402                	ld	s0,0(sp)
 a10:	0141                	addi	sp,sp,16
 a12:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
 a14:	4618                	lw	a4,8(a2)
 a16:	9f2d                	addw	a4,a4,a1
 a18:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 a1c:	6398                	ld	a4,0(a5)
 a1e:	6310                	ld	a2,0(a4)
 a20:	b7f9                	j	9ee <free+0x44>
    p->s.size += bp->s.size;
 a22:	ff852703          	lw	a4,-8(a0)
 a26:	9f31                	addw	a4,a4,a2
 a28:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 a2a:	ff053683          	ld	a3,-16(a0)
 a2e:	bfd1                	j	a02 <free+0x58>

0000000000000a30 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 a30:	7139                	addi	sp,sp,-64
 a32:	fc06                	sd	ra,56(sp)
 a34:	f822                	sd	s0,48(sp)
 a36:	f04a                	sd	s2,32(sp)
 a38:	ec4e                	sd	s3,24(sp)
 a3a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 a3c:	02051993          	slli	s3,a0,0x20
 a40:	0209d993          	srli	s3,s3,0x20
 a44:	09bd                	addi	s3,s3,15
 a46:	0049d993          	srli	s3,s3,0x4
 a4a:	2985                	addiw	s3,s3,1
 a4c:	894e                	mv	s2,s3
  if((prevp = freep) == 0){
 a4e:	00000517          	auipc	a0,0x0
 a52:	5b253503          	ld	a0,1458(a0) # 1000 <freep>
 a56:	c905                	beqz	a0,a86 <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a58:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a5a:	4798                	lw	a4,8(a5)
 a5c:	09377663          	bgeu	a4,s3,ae8 <malloc+0xb8>
 a60:	f426                	sd	s1,40(sp)
 a62:	e852                	sd	s4,16(sp)
 a64:	e456                	sd	s5,8(sp)
 a66:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 a68:	8a4e                	mv	s4,s3
 a6a:	6705                	lui	a4,0x1
 a6c:	00e9f363          	bgeu	s3,a4,a72 <malloc+0x42>
 a70:	6a05                	lui	s4,0x1
 a72:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 a76:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 a7a:	00000497          	auipc	s1,0x0
 a7e:	58648493          	addi	s1,s1,1414 # 1000 <freep>
  if(p == SBRK_ERROR)
 a82:	5afd                	li	s5,-1
 a84:	a83d                	j	ac2 <malloc+0x92>
 a86:	f426                	sd	s1,40(sp)
 a88:	e852                	sd	s4,16(sp)
 a8a:	e456                	sd	s5,8(sp)
 a8c:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 a8e:	00000797          	auipc	a5,0x0
 a92:	58278793          	addi	a5,a5,1410 # 1010 <base>
 a96:	00000717          	auipc	a4,0x0
 a9a:	56f73523          	sd	a5,1386(a4) # 1000 <freep>
 a9e:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 aa0:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
 aa4:	b7d1                	j	a68 <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
 aa6:	6398                	ld	a4,0(a5)
 aa8:	e118                	sd	a4,0(a0)
 aaa:	a899                	j	b00 <malloc+0xd0>
  hp->s.size = nu;
 aac:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 ab0:	0541                	addi	a0,a0,16
 ab2:	ef9ff0ef          	jal	9aa <free>
  return freep;
 ab6:	6088                	ld	a0,0(s1)
      if((p = morecore(nunits)) == 0)
 ab8:	c125                	beqz	a0,b18 <malloc+0xe8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 aba:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 abc:	4798                	lw	a4,8(a5)
 abe:	03277163          	bgeu	a4,s2,ae0 <malloc+0xb0>
    if(p == freep)
 ac2:	6098                	ld	a4,0(s1)
 ac4:	853e                	mv	a0,a5
 ac6:	fef71ae3          	bne	a4,a5,aba <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
 aca:	8552                	mv	a0,s4
 acc:	a2dff0ef          	jal	4f8 <sbrk>
  if(p == SBRK_ERROR)
 ad0:	fd551ee3          	bne	a0,s5,aac <malloc+0x7c>
        return 0;
 ad4:	4501                	li	a0,0
 ad6:	74a2                	ld	s1,40(sp)
 ad8:	6a42                	ld	s4,16(sp)
 ada:	6aa2                	ld	s5,8(sp)
 adc:	6b02                	ld	s6,0(sp)
 ade:	a03d                	j	b0c <malloc+0xdc>
 ae0:	74a2                	ld	s1,40(sp)
 ae2:	6a42                	ld	s4,16(sp)
 ae4:	6aa2                	ld	s5,8(sp)
 ae6:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 ae8:	fae90fe3          	beq	s2,a4,aa6 <malloc+0x76>
        p->s.size -= nunits;
 aec:	4137073b          	subw	a4,a4,s3
 af0:	c798                	sw	a4,8(a5)
        p += p->s.size;
 af2:	02071693          	slli	a3,a4,0x20
 af6:	01c6d713          	srli	a4,a3,0x1c
 afa:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 afc:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 b00:	00000717          	auipc	a4,0x0
 b04:	50a73023          	sd	a0,1280(a4) # 1000 <freep>
      return (void*)(p + 1);
 b08:	01078513          	addi	a0,a5,16
  }
}
 b0c:	70e2                	ld	ra,56(sp)
 b0e:	7442                	ld	s0,48(sp)
 b10:	7902                	ld	s2,32(sp)
 b12:	69e2                	ld	s3,24(sp)
 b14:	6121                	addi	sp,sp,64
 b16:	8082                	ret
 b18:	74a2                	ld	s1,40(sp)
 b1a:	6a42                	ld	s4,16(sp)
 b1c:	6aa2                	ld	s5,8(sp)
 b1e:	6b02                	ld	s6,0(sp)
 b20:	b7f5                	j	b0c <malloc+0xdc>
