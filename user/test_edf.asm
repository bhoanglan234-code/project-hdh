
user/_test_edf:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <burn_cpu>:
int deadline;
int status;
};

// Ham gia lap tao tai tinh toan nang bang vong lap tieu ton CPU
void burn_cpu(int ticks_count) {
   0:	1101                	addi	sp,sp,-32
   2:	ec22                	sd	s0,24(sp)
   4:	1000                	addi	s0,sp,32
// Thuc hien mot vong lap lon de tieu hao thoi gian tuong duong ticks_count
volatile int a = 0;
   6:	fe042623          	sw	zero,-20(s0)
for(int i = 0; i < ticks_count * 1200000; i++) {
   a:	001256b7          	lui	a3,0x125
   e:	f806869b          	addiw	a3,a3,-128 # 124f80 <base+0x123f70>
  12:	02a686bb          	mulw	a3,a3,a0
  16:	00a05b63          	blez	a0,2c <burn_cpu+0x2c>
  1a:	4781                	li	a5,0
a += i;
  1c:	fec42703          	lw	a4,-20(s0)
  20:	9f3d                	addw	a4,a4,a5
  22:	fee42623          	sw	a4,-20(s0)
for(int i = 0; i < ticks_count * 1200000; i++) {
  26:	2785                	addiw	a5,a5,1
  28:	fed7cae3          	blt	a5,a3,1c <burn_cpu+0x1c>
}
}
  2c:	6462                	ld	s0,24(sp)
  2e:	6105                	addi	sp,sp,32
  30:	8082                	ret

0000000000000032 <main>:
int main(int argc, char *argv[]) {
  32:	711d                	addi	sp,sp,-96
  34:	ec86                	sd	ra,88(sp)
  36:	e8a2                	sd	s0,80(sp)
  38:	1080                	addi	s0,sp,96
printf("--- START EDF SCHEDULER TEST ---\n");
  3a:	00001517          	auipc	a0,0x1
  3e:	aa650513          	addi	a0,a0,-1370 # ae0 <malloc+0xfc>
  42:	0ef000ef          	jal	930 <printf>
int fds[2];
if(pipe(fds) < 0) {
  46:	fc840513          	addi	a0,s0,-56
  4a:	4be000ef          	jal	508 <pipe>
  4e:	06054863          	bltz	a0,be <main+0x8c>
printf("Error: cannot create event pipe\n");
exit(1);
}
int pid1 = fork();
  52:	49e000ef          	jal	4f0 <fork>
if(pid1 == 0) {
  56:	e161                	bnez	a0,116 <main+0xe4>
close(fds[0]);
  58:	fc842503          	lw	a0,-56(s0)
  5c:	4c4000ef          	jal	520 <close>
// TIEN TRINH CON 1: Deadline rat gap (25 ticks)
if(set_deadline(25) < 0) {
  60:	4565                	li	a0,25
  62:	536000ef          	jal	598 <set_deadline>
  66:	06054963          	bltz	a0,d8 <main+0xa6>
  6a:	e4a6                	sd	s1,72(sp)
  6c:	e0ca                	sd	s2,64(sp)
  6e:	fc4e                	sd	s3,56(sp)
  70:	f852                	sd	s4,48(sp)
	write(fds[1], &ev, sizeof(ev));
	close(fds[1]);
exit(1);
}
struct test_event ev;
ev.process_no = 1;
  72:	4485                	li	s1,1
  74:	fa942423          	sw	s1,-88(s0)
ev.pid = getpid();
  78:	500000ef          	jal	578 <getpid>
  7c:	faa42623          	sw	a0,-84(s0)
ev.deadline = 25;
  80:	47e5                	li	a5,25
  82:	faf42823          	sw	a5,-80(s0)
ev.status = 0;
  86:	fa042a23          	sw	zero,-76(s0)
write(fds[1], &ev, sizeof(ev));
  8a:	4641                	li	a2,16
  8c:	fa840593          	addi	a1,s0,-88
  90:	fcc42503          	lw	a0,-52(s0)
  94:	484000ef          	jal	518 <write>
burn_cpu(15); // Can chay khoang 15 ticks tinh toan
  98:	453d                	li	a0,15
  9a:	f67ff0ef          	jal	0 <burn_cpu>
ev.status = 1;
  9e:	fa942a23          	sw	s1,-76(s0)
write(fds[1], &ev, sizeof(ev));
  a2:	4641                	li	a2,16
  a4:	fa840593          	addi	a1,s0,-88
  a8:	fcc42503          	lw	a0,-52(s0)
  ac:	46c000ef          	jal	518 <write>
close(fds[1]);
  b0:	fcc42503          	lw	a0,-52(s0)
  b4:	46c000ef          	jal	520 <close>
exit(0);
  b8:	4501                	li	a0,0
  ba:	43e000ef          	jal	4f8 <exit>
  be:	e4a6                	sd	s1,72(sp)
  c0:	e0ca                	sd	s2,64(sp)
  c2:	fc4e                	sd	s3,56(sp)
  c4:	f852                	sd	s4,48(sp)
printf("Error: cannot create event pipe\n");
  c6:	00001517          	auipc	a0,0x1
  ca:	a4250513          	addi	a0,a0,-1470 # b08 <malloc+0x124>
  ce:	063000ef          	jal	930 <printf>
exit(1);
  d2:	4505                	li	a0,1
  d4:	424000ef          	jal	4f8 <exit>
  d8:	e4a6                	sd	s1,72(sp)
  da:	e0ca                	sd	s2,64(sp)
  dc:	fc4e                	sd	s3,56(sp)
  de:	f852                	sd	s4,48(sp)
	ev.process_no = 1;
  e0:	4785                	li	a5,1
  e2:	faf42423          	sw	a5,-88(s0)
	ev.pid = getpid();
  e6:	492000ef          	jal	578 <getpid>
  ea:	faa42623          	sw	a0,-84(s0)
	ev.deadline = 25;
  ee:	47e5                	li	a5,25
  f0:	faf42823          	sw	a5,-80(s0)
	ev.status = -1;
  f4:	57fd                	li	a5,-1
  f6:	faf42a23          	sw	a5,-76(s0)
	write(fds[1], &ev, sizeof(ev));
  fa:	4641                	li	a2,16
  fc:	fa840593          	addi	a1,s0,-88
 100:	fcc42503          	lw	a0,-52(s0)
 104:	414000ef          	jal	518 <write>
	close(fds[1]);
 108:	fcc42503          	lw	a0,-52(s0)
 10c:	414000ef          	jal	520 <close>
exit(1);
 110:	4505                	li	a0,1
 112:	3e6000ef          	jal	4f8 <exit>
}
int pid2 = fork();
 116:	3da000ef          	jal	4f0 <fork>
if(pid2 == 0) {
 11a:	e945                	bnez	a0,1ca <main+0x198>
close(fds[0]);
 11c:	fc842503          	lw	a0,-56(s0)
 120:	400000ef          	jal	520 <close>
// TIEN TRINH CON 2: Deadline thoai mai hon (80 ticks)
if(set_deadline(80) < 0) {
 124:	05000513          	li	a0,80
 128:	470000ef          	jal	598 <set_deadline>
 12c:	04054f63          	bltz	a0,18a <main+0x158>
 130:	e4a6                	sd	s1,72(sp)
 132:	e0ca                	sd	s2,64(sp)
 134:	fc4e                	sd	s3,56(sp)
 136:	f852                	sd	s4,48(sp)
	write(fds[1], &ev, sizeof(ev));
	close(fds[1]);
exit(1);
}
struct test_event ev;
ev.process_no = 2;
 138:	4789                	li	a5,2
 13a:	faf42423          	sw	a5,-88(s0)
ev.pid = getpid();
 13e:	43a000ef          	jal	578 <getpid>
 142:	faa42623          	sw	a0,-84(s0)
ev.deadline = 80;
 146:	05000793          	li	a5,80
 14a:	faf42823          	sw	a5,-80(s0)
ev.status = 0;
 14e:	fa042a23          	sw	zero,-76(s0)
write(fds[1], &ev, sizeof(ev));
 152:	4641                	li	a2,16
 154:	fa840593          	addi	a1,s0,-88
 158:	fcc42503          	lw	a0,-52(s0)
 15c:	3bc000ef          	jal	518 <write>
burn_cpu(40); // Can chay khoang 40 ticks tinh toan nang
 160:	02800513          	li	a0,40
 164:	e9dff0ef          	jal	0 <burn_cpu>
ev.status = 1;
 168:	4785                	li	a5,1
 16a:	faf42a23          	sw	a5,-76(s0)
write(fds[1], &ev, sizeof(ev));
 16e:	4641                	li	a2,16
 170:	fa840593          	addi	a1,s0,-88
 174:	fcc42503          	lw	a0,-52(s0)
 178:	3a0000ef          	jal	518 <write>
close(fds[1]);
 17c:	fcc42503          	lw	a0,-52(s0)
 180:	3a0000ef          	jal	520 <close>
exit(0);
 184:	4501                	li	a0,0
 186:	372000ef          	jal	4f8 <exit>
 18a:	e4a6                	sd	s1,72(sp)
 18c:	e0ca                	sd	s2,64(sp)
 18e:	fc4e                	sd	s3,56(sp)
 190:	f852                	sd	s4,48(sp)
	ev.process_no = 2;
 192:	4789                	li	a5,2
 194:	faf42423          	sw	a5,-88(s0)
	ev.pid = getpid();
 198:	3e0000ef          	jal	578 <getpid>
 19c:	faa42623          	sw	a0,-84(s0)
	ev.deadline = 80;
 1a0:	05000793          	li	a5,80
 1a4:	faf42823          	sw	a5,-80(s0)
	ev.status = -1;
 1a8:	57fd                	li	a5,-1
 1aa:	faf42a23          	sw	a5,-76(s0)
	write(fds[1], &ev, sizeof(ev));
 1ae:	4641                	li	a2,16
 1b0:	fa840593          	addi	a1,s0,-88
 1b4:	fcc42503          	lw	a0,-52(s0)
 1b8:	360000ef          	jal	518 <write>
	close(fds[1]);
 1bc:	fcc42503          	lw	a0,-52(s0)
 1c0:	360000ef          	jal	520 <close>
exit(1);
 1c4:	4505                	li	a0,1
 1c6:	332000ef          	jal	4f8 <exit>
 1ca:	e4a6                	sd	s1,72(sp)
 1cc:	e0ca                	sd	s2,64(sp)
 1ce:	fc4e                	sd	s3,56(sp)
 1d0:	f852                	sd	s4,48(sp)
}
close(fds[1]);
 1d2:	fcc42503          	lw	a0,-52(s0)
 1d6:	34a000ef          	jal	520 <close>
// Tien trinh cha cho ca hai tien trinh con ket thuc de tong hop ket qua
wait(0);
 1da:	4501                	li	a0,0
 1dc:	324000ef          	jal	500 <wait>
wait(0);
 1e0:	4501                	li	a0,0
 1e2:	31e000ef          	jal	500 <wait>
struct test_event ev;
while(read(fds[0], &ev, sizeof(ev)) == sizeof(ev)) {
if(ev.status == -1) {
 1e6:	54fd                	li	s1,-1
printf("Error: set_deadline failed for P%d\n", ev.process_no);
} else if(ev.status == 0) {
printf("[Init] Process P%d (PID %d) - Deadline: %d ticks\n", ev.process_no, ev.pid, ev.deadline);
} else {
printf("[Done] Process P%d completed safely.\n", ev.process_no);
 1e8:	00001997          	auipc	s3,0x1
 1ec:	9a898993          	addi	s3,s3,-1624 # b90 <malloc+0x1ac>
printf("[Init] Process P%d (PID %d) - Deadline: %d ticks\n", ev.process_no, ev.pid, ev.deadline);
 1f0:	00001917          	auipc	s2,0x1
 1f4:	96890913          	addi	s2,s2,-1688 # b58 <malloc+0x174>
printf("Error: set_deadline failed for P%d\n", ev.process_no);
 1f8:	00001a17          	auipc	s4,0x1
 1fc:	938a0a13          	addi	s4,s4,-1736 # b30 <malloc+0x14c>
while(read(fds[0], &ev, sizeof(ev)) == sizeof(ev)) {
 200:	a821                	j	218 <main+0x1e6>
printf("Error: set_deadline failed for P%d\n", ev.process_no);
 202:	fb842583          	lw	a1,-72(s0)
 206:	8552                	mv	a0,s4
 208:	728000ef          	jal	930 <printf>
 20c:	a031                	j	218 <main+0x1e6>
printf("[Done] Process P%d completed safely.\n", ev.process_no);
 20e:	fb842583          	lw	a1,-72(s0)
 212:	854e                	mv	a0,s3
 214:	71c000ef          	jal	930 <printf>
while(read(fds[0], &ev, sizeof(ev)) == sizeof(ev)) {
 218:	4641                	li	a2,16
 21a:	fb840593          	addi	a1,s0,-72
 21e:	fc842503          	lw	a0,-56(s0)
 222:	2ee000ef          	jal	510 <read>
 226:	47c1                	li	a5,16
 228:	02f51163          	bne	a0,a5,24a <main+0x218>
if(ev.status == -1) {
 22c:	fc442783          	lw	a5,-60(s0)
 230:	fc9789e3          	beq	a5,s1,202 <main+0x1d0>
} else if(ev.status == 0) {
 234:	ffe9                	bnez	a5,20e <main+0x1dc>
printf("[Init] Process P%d (PID %d) - Deadline: %d ticks\n", ev.process_no, ev.pid, ev.deadline);
 236:	fc042683          	lw	a3,-64(s0)
 23a:	fbc42603          	lw	a2,-68(s0)
 23e:	fb842583          	lw	a1,-72(s0)
 242:	854a                	mv	a0,s2
 244:	6ec000ef          	jal	930 <printf>
 248:	bfc1                	j	218 <main+0x1e6>
}
}
close(fds[0]);
 24a:	fc842503          	lw	a0,-56(s0)
 24e:	2d2000ef          	jal	520 <close>
printf("--- END EDF SCHEDULER TEST ---\n");
 252:	00001517          	auipc	a0,0x1
 256:	96650513          	addi	a0,a0,-1690 # bb8 <malloc+0x1d4>
 25a:	6d6000ef          	jal	930 <printf>
exit(0);
 25e:	4501                	li	a0,0
 260:	298000ef          	jal	4f8 <exit>

0000000000000264 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 264:	1141                	addi	sp,sp,-16
 266:	e406                	sd	ra,8(sp)
 268:	e022                	sd	s0,0(sp)
 26a:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 26c:	dc7ff0ef          	jal	32 <main>
  exit(r);
 270:	288000ef          	jal	4f8 <exit>

0000000000000274 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
 274:	1141                	addi	sp,sp,-16
 276:	e422                	sd	s0,8(sp)
 278:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 27a:	87aa                	mv	a5,a0
 27c:	0585                	addi	a1,a1,1
 27e:	0785                	addi	a5,a5,1
 280:	fff5c703          	lbu	a4,-1(a1)
 284:	fee78fa3          	sb	a4,-1(a5)
 288:	fb75                	bnez	a4,27c <strcpy+0x8>
    ;
  return os;
}
 28a:	6422                	ld	s0,8(sp)
 28c:	0141                	addi	sp,sp,16
 28e:	8082                	ret

0000000000000290 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 290:	1141                	addi	sp,sp,-16
 292:	e422                	sd	s0,8(sp)
 294:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 296:	00054783          	lbu	a5,0(a0)
 29a:	cb91                	beqz	a5,2ae <strcmp+0x1e>
 29c:	0005c703          	lbu	a4,0(a1)
 2a0:	00f71763          	bne	a4,a5,2ae <strcmp+0x1e>
    p++, q++;
 2a4:	0505                	addi	a0,a0,1
 2a6:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 2a8:	00054783          	lbu	a5,0(a0)
 2ac:	fbe5                	bnez	a5,29c <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
 2ae:	0005c503          	lbu	a0,0(a1)
}
 2b2:	40a7853b          	subw	a0,a5,a0
 2b6:	6422                	ld	s0,8(sp)
 2b8:	0141                	addi	sp,sp,16
 2ba:	8082                	ret

00000000000002bc <strlen>:

uint
strlen(const char *s)
{
 2bc:	1141                	addi	sp,sp,-16
 2be:	e422                	sd	s0,8(sp)
 2c0:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 2c2:	00054783          	lbu	a5,0(a0)
 2c6:	cf91                	beqz	a5,2e2 <strlen+0x26>
 2c8:	0505                	addi	a0,a0,1
 2ca:	87aa                	mv	a5,a0
 2cc:	86be                	mv	a3,a5
 2ce:	0785                	addi	a5,a5,1
 2d0:	fff7c703          	lbu	a4,-1(a5)
 2d4:	ff65                	bnez	a4,2cc <strlen+0x10>
 2d6:	40a6853b          	subw	a0,a3,a0
 2da:	2505                	addiw	a0,a0,1
    ;
  return n;
}
 2dc:	6422                	ld	s0,8(sp)
 2de:	0141                	addi	sp,sp,16
 2e0:	8082                	ret
  for(n = 0; s[n]; n++)
 2e2:	4501                	li	a0,0
 2e4:	bfe5                	j	2dc <strlen+0x20>

00000000000002e6 <memset>:

void*
memset(void *dst, int c, uint n)
{
 2e6:	1141                	addi	sp,sp,-16
 2e8:	e422                	sd	s0,8(sp)
 2ea:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 2ec:	ca19                	beqz	a2,302 <memset+0x1c>
 2ee:	87aa                	mv	a5,a0
 2f0:	1602                	slli	a2,a2,0x20
 2f2:	9201                	srli	a2,a2,0x20
 2f4:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 2f8:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 2fc:	0785                	addi	a5,a5,1
 2fe:	fee79de3          	bne	a5,a4,2f8 <memset+0x12>
  }
  return dst;
}
 302:	6422                	ld	s0,8(sp)
 304:	0141                	addi	sp,sp,16
 306:	8082                	ret

0000000000000308 <strchr>:

char*
strchr(const char *s, char c)
{
 308:	1141                	addi	sp,sp,-16
 30a:	e422                	sd	s0,8(sp)
 30c:	0800                	addi	s0,sp,16
  for(; *s; s++)
 30e:	00054783          	lbu	a5,0(a0)
 312:	cb99                	beqz	a5,328 <strchr+0x20>
    if(*s == c)
 314:	00f58763          	beq	a1,a5,322 <strchr+0x1a>
  for(; *s; s++)
 318:	0505                	addi	a0,a0,1
 31a:	00054783          	lbu	a5,0(a0)
 31e:	fbfd                	bnez	a5,314 <strchr+0xc>
      return (char*)s;
  return 0;
 320:	4501                	li	a0,0
}
 322:	6422                	ld	s0,8(sp)
 324:	0141                	addi	sp,sp,16
 326:	8082                	ret
  return 0;
 328:	4501                	li	a0,0
 32a:	bfe5                	j	322 <strchr+0x1a>

000000000000032c <gets>:

char*
gets(char *buf, int max)
{
 32c:	711d                	addi	sp,sp,-96
 32e:	ec86                	sd	ra,88(sp)
 330:	e8a2                	sd	s0,80(sp)
 332:	e4a6                	sd	s1,72(sp)
 334:	e0ca                	sd	s2,64(sp)
 336:	fc4e                	sd	s3,56(sp)
 338:	f852                	sd	s4,48(sp)
 33a:	f456                	sd	s5,40(sp)
 33c:	f05a                	sd	s6,32(sp)
 33e:	ec5e                	sd	s7,24(sp)
 340:	1080                	addi	s0,sp,96
 342:	8baa                	mv	s7,a0
 344:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 346:	892a                	mv	s2,a0
 348:	4481                	li	s1,0
    cc = read(0, &c, 1);
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
 34a:	4aa9                	li	s5,10
 34c:	4b35                	li	s6,13
  for(i=0; i+1 < max; ){
 34e:	89a6                	mv	s3,s1
 350:	2485                	addiw	s1,s1,1
 352:	0344d663          	bge	s1,s4,37e <gets+0x52>
    cc = read(0, &c, 1);
 356:	4605                	li	a2,1
 358:	faf40593          	addi	a1,s0,-81
 35c:	4501                	li	a0,0
 35e:	1b2000ef          	jal	510 <read>
    if(cc < 1)
 362:	00a05e63          	blez	a0,37e <gets+0x52>
    buf[i++] = c;
 366:	faf44783          	lbu	a5,-81(s0)
 36a:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 36e:	01578763          	beq	a5,s5,37c <gets+0x50>
 372:	0905                	addi	s2,s2,1
 374:	fd679de3          	bne	a5,s6,34e <gets+0x22>
    buf[i++] = c;
 378:	89a6                	mv	s3,s1
 37a:	a011                	j	37e <gets+0x52>
 37c:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
 37e:	99de                	add	s3,s3,s7
 380:	00098023          	sb	zero,0(s3)
  return buf;
}
 384:	855e                	mv	a0,s7
 386:	60e6                	ld	ra,88(sp)
 388:	6446                	ld	s0,80(sp)
 38a:	64a6                	ld	s1,72(sp)
 38c:	6906                	ld	s2,64(sp)
 38e:	79e2                	ld	s3,56(sp)
 390:	7a42                	ld	s4,48(sp)
 392:	7aa2                	ld	s5,40(sp)
 394:	7b02                	ld	s6,32(sp)
 396:	6be2                	ld	s7,24(sp)
 398:	6125                	addi	sp,sp,96
 39a:	8082                	ret

000000000000039c <stat>:

int
stat(const char *n, struct stat *st)
{
 39c:	1101                	addi	sp,sp,-32
 39e:	ec06                	sd	ra,24(sp)
 3a0:	e822                	sd	s0,16(sp)
 3a2:	e04a                	sd	s2,0(sp)
 3a4:	1000                	addi	s0,sp,32
 3a6:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 3a8:	4581                	li	a1,0
 3aa:	18e000ef          	jal	538 <open>
  if(fd < 0)
 3ae:	02054263          	bltz	a0,3d2 <stat+0x36>
 3b2:	e426                	sd	s1,8(sp)
 3b4:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 3b6:	85ca                	mv	a1,s2
 3b8:	198000ef          	jal	550 <fstat>
 3bc:	892a                	mv	s2,a0
  close(fd);
 3be:	8526                	mv	a0,s1
 3c0:	160000ef          	jal	520 <close>
  return r;
 3c4:	64a2                	ld	s1,8(sp)
}
 3c6:	854a                	mv	a0,s2
 3c8:	60e2                	ld	ra,24(sp)
 3ca:	6442                	ld	s0,16(sp)
 3cc:	6902                	ld	s2,0(sp)
 3ce:	6105                	addi	sp,sp,32
 3d0:	8082                	ret
    return -1;
 3d2:	597d                	li	s2,-1
 3d4:	bfcd                	j	3c6 <stat+0x2a>

00000000000003d6 <atoi>:

int
atoi(const char *s)
{
 3d6:	1141                	addi	sp,sp,-16
 3d8:	e422                	sd	s0,8(sp)
 3da:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 3dc:	00054683          	lbu	a3,0(a0)
 3e0:	fd06879b          	addiw	a5,a3,-48
 3e4:	0ff7f793          	zext.b	a5,a5
 3e8:	4625                	li	a2,9
 3ea:	02f66863          	bltu	a2,a5,41a <atoi+0x44>
 3ee:	872a                	mv	a4,a0
  n = 0;
 3f0:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
 3f2:	0705                	addi	a4,a4,1
 3f4:	0025179b          	slliw	a5,a0,0x2
 3f8:	9fa9                	addw	a5,a5,a0
 3fa:	0017979b          	slliw	a5,a5,0x1
 3fe:	9fb5                	addw	a5,a5,a3
 400:	fd07851b          	addiw	a0,a5,-48
  while('0' <= *s && *s <= '9')
 404:	00074683          	lbu	a3,0(a4)
 408:	fd06879b          	addiw	a5,a3,-48
 40c:	0ff7f793          	zext.b	a5,a5
 410:	fef671e3          	bgeu	a2,a5,3f2 <atoi+0x1c>
  return n;
}
 414:	6422                	ld	s0,8(sp)
 416:	0141                	addi	sp,sp,16
 418:	8082                	ret
  n = 0;
 41a:	4501                	li	a0,0
 41c:	bfe5                	j	414 <atoi+0x3e>

000000000000041e <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 41e:	1141                	addi	sp,sp,-16
 420:	e422                	sd	s0,8(sp)
 422:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 424:	02b57463          	bgeu	a0,a1,44c <memmove+0x2e>
    while(n-- > 0)
 428:	00c05f63          	blez	a2,446 <memmove+0x28>
 42c:	1602                	slli	a2,a2,0x20
 42e:	9201                	srli	a2,a2,0x20
 430:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 434:	872a                	mv	a4,a0
      *dst++ = *src++;
 436:	0585                	addi	a1,a1,1
 438:	0705                	addi	a4,a4,1
 43a:	fff5c683          	lbu	a3,-1(a1)
 43e:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 442:	fef71ae3          	bne	a4,a5,436 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 446:	6422                	ld	s0,8(sp)
 448:	0141                	addi	sp,sp,16
 44a:	8082                	ret
    dst += n;
 44c:	00c50733          	add	a4,a0,a2
    src += n;
 450:	95b2                	add	a1,a1,a2
    while(n-- > 0)
 452:	fec05ae3          	blez	a2,446 <memmove+0x28>
 456:	fff6079b          	addiw	a5,a2,-1
 45a:	1782                	slli	a5,a5,0x20
 45c:	9381                	srli	a5,a5,0x20
 45e:	fff7c793          	not	a5,a5
 462:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 464:	15fd                	addi	a1,a1,-1
 466:	177d                	addi	a4,a4,-1
 468:	0005c683          	lbu	a3,0(a1)
 46c:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 470:	fee79ae3          	bne	a5,a4,464 <memmove+0x46>
 474:	bfc9                	j	446 <memmove+0x28>

0000000000000476 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 476:	1141                	addi	sp,sp,-16
 478:	e422                	sd	s0,8(sp)
 47a:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 47c:	ca05                	beqz	a2,4ac <memcmp+0x36>
 47e:	fff6069b          	addiw	a3,a2,-1
 482:	1682                	slli	a3,a3,0x20
 484:	9281                	srli	a3,a3,0x20
 486:	0685                	addi	a3,a3,1
 488:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
 48a:	00054783          	lbu	a5,0(a0)
 48e:	0005c703          	lbu	a4,0(a1)
 492:	00e79863          	bne	a5,a4,4a2 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
 496:	0505                	addi	a0,a0,1
    p2++;
 498:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 49a:	fed518e3          	bne	a0,a3,48a <memcmp+0x14>
  }
  return 0;
 49e:	4501                	li	a0,0
 4a0:	a019                	j	4a6 <memcmp+0x30>
      return *p1 - *p2;
 4a2:	40e7853b          	subw	a0,a5,a4
}
 4a6:	6422                	ld	s0,8(sp)
 4a8:	0141                	addi	sp,sp,16
 4aa:	8082                	ret
  return 0;
 4ac:	4501                	li	a0,0
 4ae:	bfe5                	j	4a6 <memcmp+0x30>

00000000000004b0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 4b0:	1141                	addi	sp,sp,-16
 4b2:	e406                	sd	ra,8(sp)
 4b4:	e022                	sd	s0,0(sp)
 4b6:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 4b8:	f67ff0ef          	jal	41e <memmove>
}
 4bc:	60a2                	ld	ra,8(sp)
 4be:	6402                	ld	s0,0(sp)
 4c0:	0141                	addi	sp,sp,16
 4c2:	8082                	ret

00000000000004c4 <sbrk>:

char *
sbrk(int n) {
 4c4:	1141                	addi	sp,sp,-16
 4c6:	e406                	sd	ra,8(sp)
 4c8:	e022                	sd	s0,0(sp)
 4ca:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 4cc:	4585                	li	a1,1
 4ce:	0b2000ef          	jal	580 <sys_sbrk>
}
 4d2:	60a2                	ld	ra,8(sp)
 4d4:	6402                	ld	s0,0(sp)
 4d6:	0141                	addi	sp,sp,16
 4d8:	8082                	ret

00000000000004da <sbrklazy>:

char *
sbrklazy(int n) {
 4da:	1141                	addi	sp,sp,-16
 4dc:	e406                	sd	ra,8(sp)
 4de:	e022                	sd	s0,0(sp)
 4e0:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 4e2:	4589                	li	a1,2
 4e4:	09c000ef          	jal	580 <sys_sbrk>
}
 4e8:	60a2                	ld	ra,8(sp)
 4ea:	6402                	ld	s0,0(sp)
 4ec:	0141                	addi	sp,sp,16
 4ee:	8082                	ret

00000000000004f0 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 4f0:	4885                	li	a7,1
 ecall
 4f2:	00000073          	ecall
 ret
 4f6:	8082                	ret

00000000000004f8 <exit>:
.global exit
exit:
 li a7, SYS_exit
 4f8:	4889                	li	a7,2
 ecall
 4fa:	00000073          	ecall
 ret
 4fe:	8082                	ret

0000000000000500 <wait>:
.global wait
wait:
 li a7, SYS_wait
 500:	488d                	li	a7,3
 ecall
 502:	00000073          	ecall
 ret
 506:	8082                	ret

0000000000000508 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 508:	4891                	li	a7,4
 ecall
 50a:	00000073          	ecall
 ret
 50e:	8082                	ret

0000000000000510 <read>:
.global read
read:
 li a7, SYS_read
 510:	4895                	li	a7,5
 ecall
 512:	00000073          	ecall
 ret
 516:	8082                	ret

0000000000000518 <write>:
.global write
write:
 li a7, SYS_write
 518:	48c1                	li	a7,16
 ecall
 51a:	00000073          	ecall
 ret
 51e:	8082                	ret

0000000000000520 <close>:
.global close
close:
 li a7, SYS_close
 520:	48d5                	li	a7,21
 ecall
 522:	00000073          	ecall
 ret
 526:	8082                	ret

0000000000000528 <kill>:
.global kill
kill:
 li a7, SYS_kill
 528:	4899                	li	a7,6
 ecall
 52a:	00000073          	ecall
 ret
 52e:	8082                	ret

0000000000000530 <exec>:
.global exec
exec:
 li a7, SYS_exec
 530:	489d                	li	a7,7
 ecall
 532:	00000073          	ecall
 ret
 536:	8082                	ret

0000000000000538 <open>:
.global open
open:
 li a7, SYS_open
 538:	48bd                	li	a7,15
 ecall
 53a:	00000073          	ecall
 ret
 53e:	8082                	ret

0000000000000540 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 540:	48c5                	li	a7,17
 ecall
 542:	00000073          	ecall
 ret
 546:	8082                	ret

0000000000000548 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 548:	48c9                	li	a7,18
 ecall
 54a:	00000073          	ecall
 ret
 54e:	8082                	ret

0000000000000550 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 550:	48a1                	li	a7,8
 ecall
 552:	00000073          	ecall
 ret
 556:	8082                	ret

0000000000000558 <link>:
.global link
link:
 li a7, SYS_link
 558:	48cd                	li	a7,19
 ecall
 55a:	00000073          	ecall
 ret
 55e:	8082                	ret

0000000000000560 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 560:	48d1                	li	a7,20
 ecall
 562:	00000073          	ecall
 ret
 566:	8082                	ret

0000000000000568 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 568:	48a5                	li	a7,9
 ecall
 56a:	00000073          	ecall
 ret
 56e:	8082                	ret

0000000000000570 <dup>:
.global dup
dup:
 li a7, SYS_dup
 570:	48a9                	li	a7,10
 ecall
 572:	00000073          	ecall
 ret
 576:	8082                	ret

0000000000000578 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 578:	48ad                	li	a7,11
 ecall
 57a:	00000073          	ecall
 ret
 57e:	8082                	ret

0000000000000580 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 580:	48b1                	li	a7,12
 ecall
 582:	00000073          	ecall
 ret
 586:	8082                	ret

0000000000000588 <pause>:
.global pause
pause:
 li a7, SYS_pause
 588:	48b5                	li	a7,13
 ecall
 58a:	00000073          	ecall
 ret
 58e:	8082                	ret

0000000000000590 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 590:	48b9                	li	a7,14
 ecall
 592:	00000073          	ecall
 ret
 596:	8082                	ret

0000000000000598 <set_deadline>:
.global set_deadline
set_deadline:
 li a7, SYS_set_deadline
 598:	48d9                	li	a7,22
 ecall
 59a:	00000073          	ecall
 ret
 59e:	8082                	ret

00000000000005a0 <get_edf_stats>:
.global get_edf_stats
get_edf_stats:
 li a7, SYS_get_edf_stats
 5a0:	48dd                	li	a7,23
 ecall
 5a2:	00000073          	ecall
 ret
 5a6:	8082                	ret

00000000000005a8 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 5a8:	1101                	addi	sp,sp,-32
 5aa:	ec06                	sd	ra,24(sp)
 5ac:	e822                	sd	s0,16(sp)
 5ae:	1000                	addi	s0,sp,32
 5b0:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 5b4:	4605                	li	a2,1
 5b6:	fef40593          	addi	a1,s0,-17
 5ba:	f5fff0ef          	jal	518 <write>
}
 5be:	60e2                	ld	ra,24(sp)
 5c0:	6442                	ld	s0,16(sp)
 5c2:	6105                	addi	sp,sp,32
 5c4:	8082                	ret

00000000000005c6 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 5c6:	715d                	addi	sp,sp,-80
 5c8:	e486                	sd	ra,72(sp)
 5ca:	e0a2                	sd	s0,64(sp)
 5cc:	f84a                	sd	s2,48(sp)
 5ce:	0880                	addi	s0,sp,80
 5d0:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if(sgn && xx < 0){
 5d2:	c299                	beqz	a3,5d8 <printint+0x12>
 5d4:	0805c363          	bltz	a1,65a <printint+0x94>
  neg = 0;
 5d8:	4881                	li	a7,0
 5da:	fb840693          	addi	a3,s0,-72
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
 5de:	4781                	li	a5,0
  do{
    buf[i++] = digits[x % base];
 5e0:	00000517          	auipc	a0,0x0
 5e4:	60050513          	addi	a0,a0,1536 # be0 <digits>
 5e8:	883e                	mv	a6,a5
 5ea:	2785                	addiw	a5,a5,1
 5ec:	02c5f733          	remu	a4,a1,a2
 5f0:	972a                	add	a4,a4,a0
 5f2:	00074703          	lbu	a4,0(a4)
 5f6:	00e68023          	sb	a4,0(a3)
  }while((x /= base) != 0);
 5fa:	872e                	mv	a4,a1
 5fc:	02c5d5b3          	divu	a1,a1,a2
 600:	0685                	addi	a3,a3,1
 602:	fec773e3          	bgeu	a4,a2,5e8 <printint+0x22>
  if(neg)
 606:	00088b63          	beqz	a7,61c <printint+0x56>
    buf[i++] = '-';
 60a:	fd078793          	addi	a5,a5,-48
 60e:	97a2                	add	a5,a5,s0
 610:	02d00713          	li	a4,45
 614:	fee78423          	sb	a4,-24(a5)
 618:	0028079b          	addiw	a5,a6,2

  while(--i >= 0)
 61c:	02f05a63          	blez	a5,650 <printint+0x8a>
 620:	fc26                	sd	s1,56(sp)
 622:	f44e                	sd	s3,40(sp)
 624:	fb840713          	addi	a4,s0,-72
 628:	00f704b3          	add	s1,a4,a5
 62c:	fff70993          	addi	s3,a4,-1
 630:	99be                	add	s3,s3,a5
 632:	37fd                	addiw	a5,a5,-1
 634:	1782                	slli	a5,a5,0x20
 636:	9381                	srli	a5,a5,0x20
 638:	40f989b3          	sub	s3,s3,a5
    putc(fd, buf[i]);
 63c:	fff4c583          	lbu	a1,-1(s1)
 640:	854a                	mv	a0,s2
 642:	f67ff0ef          	jal	5a8 <putc>
  while(--i >= 0)
 646:	14fd                	addi	s1,s1,-1
 648:	ff349ae3          	bne	s1,s3,63c <printint+0x76>
 64c:	74e2                	ld	s1,56(sp)
 64e:	79a2                	ld	s3,40(sp)
}
 650:	60a6                	ld	ra,72(sp)
 652:	6406                	ld	s0,64(sp)
 654:	7942                	ld	s2,48(sp)
 656:	6161                	addi	sp,sp,80
 658:	8082                	ret
    x = -xx;
 65a:	40b005b3          	neg	a1,a1
    neg = 1;
 65e:	4885                	li	a7,1
    x = -xx;
 660:	bfad                	j	5da <printint+0x14>

0000000000000662 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 662:	711d                	addi	sp,sp,-96
 664:	ec86                	sd	ra,88(sp)
 666:	e8a2                	sd	s0,80(sp)
 668:	e0ca                	sd	s2,64(sp)
 66a:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
 66c:	0005c903          	lbu	s2,0(a1)
 670:	28090663          	beqz	s2,8fc <vprintf+0x29a>
 674:	e4a6                	sd	s1,72(sp)
 676:	fc4e                	sd	s3,56(sp)
 678:	f852                	sd	s4,48(sp)
 67a:	f456                	sd	s5,40(sp)
 67c:	f05a                	sd	s6,32(sp)
 67e:	ec5e                	sd	s7,24(sp)
 680:	e862                	sd	s8,16(sp)
 682:	e466                	sd	s9,8(sp)
 684:	8b2a                	mv	s6,a0
 686:	8a2e                	mv	s4,a1
 688:	8bb2                	mv	s7,a2
  state = 0;
 68a:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
 68c:	4481                	li	s1,0
 68e:	4701                	li	a4,0
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
 690:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
 694:	06400c13          	li	s8,100
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
 698:	06c00c93          	li	s9,108
 69c:	a005                	j	6bc <vprintf+0x5a>
        putc(fd, c0);
 69e:	85ca                	mv	a1,s2
 6a0:	855a                	mv	a0,s6
 6a2:	f07ff0ef          	jal	5a8 <putc>
 6a6:	a019                	j	6ac <vprintf+0x4a>
    } else if(state == '%'){
 6a8:	03598263          	beq	s3,s5,6cc <vprintf+0x6a>
  for(i = 0; fmt[i]; i++){
 6ac:	2485                	addiw	s1,s1,1
 6ae:	8726                	mv	a4,s1
 6b0:	009a07b3          	add	a5,s4,s1
 6b4:	0007c903          	lbu	s2,0(a5)
 6b8:	22090a63          	beqz	s2,8ec <vprintf+0x28a>
    c0 = fmt[i] & 0xff;
 6bc:	0009079b          	sext.w	a5,s2
    if(state == 0){
 6c0:	fe0994e3          	bnez	s3,6a8 <vprintf+0x46>
      if(c0 == '%'){
 6c4:	fd579de3          	bne	a5,s5,69e <vprintf+0x3c>
        state = '%';
 6c8:	89be                	mv	s3,a5
 6ca:	b7cd                	j	6ac <vprintf+0x4a>
      if(c0) c1 = fmt[i+1] & 0xff;
 6cc:	00ea06b3          	add	a3,s4,a4
 6d0:	0016c683          	lbu	a3,1(a3)
      c1 = c2 = 0;
 6d4:	8636                	mv	a2,a3
      if(c1) c2 = fmt[i+2] & 0xff;
 6d6:	c681                	beqz	a3,6de <vprintf+0x7c>
 6d8:	9752                	add	a4,a4,s4
 6da:	00274603          	lbu	a2,2(a4)
      if(c0 == 'd'){
 6de:	05878363          	beq	a5,s8,724 <vprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
 6e2:	05978d63          	beq	a5,s9,73c <vprintf+0xda>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if(c0 == 'u'){
 6e6:	07500713          	li	a4,117
 6ea:	0ee78763          	beq	a5,a4,7d8 <vprintf+0x176>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if(c0 == 'x'){
 6ee:	07800713          	li	a4,120
 6f2:	12e78963          	beq	a5,a4,824 <vprintf+0x1c2>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if(c0 == 'p'){
 6f6:	07000713          	li	a4,112
 6fa:	14e78e63          	beq	a5,a4,856 <vprintf+0x1f4>
        printptr(fd, va_arg(ap, uint64));
      } else if(c0 == 'c'){
 6fe:	06300713          	li	a4,99
 702:	18e78e63          	beq	a5,a4,89e <vprintf+0x23c>
        putc(fd, va_arg(ap, uint32));
      } else if(c0 == 's'){
 706:	07300713          	li	a4,115
 70a:	1ae78463          	beq	a5,a4,8b2 <vprintf+0x250>
        if((s = va_arg(ap, char*)) == 0)
          s = "(null)";
        for(; *s; s++)
          putc(fd, *s);
      } else if(c0 == '%'){
 70e:	02500713          	li	a4,37
 712:	04e79563          	bne	a5,a4,75c <vprintf+0xfa>
        putc(fd, '%');
 716:	02500593          	li	a1,37
 71a:	855a                	mv	a0,s6
 71c:	e8dff0ef          	jal	5a8 <putc>
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
 720:	4981                	li	s3,0
 722:	b769                	j	6ac <vprintf+0x4a>
        printint(fd, va_arg(ap, int), 10, 1);
 724:	008b8913          	addi	s2,s7,8
 728:	4685                	li	a3,1
 72a:	4629                	li	a2,10
 72c:	000ba583          	lw	a1,0(s7)
 730:	855a                	mv	a0,s6
 732:	e95ff0ef          	jal	5c6 <printint>
 736:	8bca                	mv	s7,s2
      state = 0;
 738:	4981                	li	s3,0
 73a:	bf8d                	j	6ac <vprintf+0x4a>
      } else if(c0 == 'l' && c1 == 'd'){
 73c:	06400793          	li	a5,100
 740:	02f68963          	beq	a3,a5,772 <vprintf+0x110>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 744:	06c00793          	li	a5,108
 748:	04f68263          	beq	a3,a5,78c <vprintf+0x12a>
      } else if(c0 == 'l' && c1 == 'u'){
 74c:	07500793          	li	a5,117
 750:	0af68063          	beq	a3,a5,7f0 <vprintf+0x18e>
      } else if(c0 == 'l' && c1 == 'x'){
 754:	07800793          	li	a5,120
 758:	0ef68263          	beq	a3,a5,83c <vprintf+0x1da>
        putc(fd, '%');
 75c:	02500593          	li	a1,37
 760:	855a                	mv	a0,s6
 762:	e47ff0ef          	jal	5a8 <putc>
        putc(fd, c0);
 766:	85ca                	mv	a1,s2
 768:	855a                	mv	a0,s6
 76a:	e3fff0ef          	jal	5a8 <putc>
      state = 0;
 76e:	4981                	li	s3,0
 770:	bf35                	j	6ac <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 772:	008b8913          	addi	s2,s7,8
 776:	4685                	li	a3,1
 778:	4629                	li	a2,10
 77a:	000bb583          	ld	a1,0(s7)
 77e:	855a                	mv	a0,s6
 780:	e47ff0ef          	jal	5c6 <printint>
        i += 1;
 784:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 786:	8bca                	mv	s7,s2
      state = 0;
 788:	4981                	li	s3,0
        i += 1;
 78a:	b70d                	j	6ac <vprintf+0x4a>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 78c:	06400793          	li	a5,100
 790:	02f60763          	beq	a2,a5,7be <vprintf+0x15c>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 794:	07500793          	li	a5,117
 798:	06f60963          	beq	a2,a5,80a <vprintf+0x1a8>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 79c:	07800793          	li	a5,120
 7a0:	faf61ee3          	bne	a2,a5,75c <vprintf+0xfa>
        printint(fd, va_arg(ap, uint64), 16, 0);
 7a4:	008b8913          	addi	s2,s7,8
 7a8:	4681                	li	a3,0
 7aa:	4641                	li	a2,16
 7ac:	000bb583          	ld	a1,0(s7)
 7b0:	855a                	mv	a0,s6
 7b2:	e15ff0ef          	jal	5c6 <printint>
        i += 2;
 7b6:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 7b8:	8bca                	mv	s7,s2
      state = 0;
 7ba:	4981                	li	s3,0
        i += 2;
 7bc:	bdc5                	j	6ac <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 1);
 7be:	008b8913          	addi	s2,s7,8
 7c2:	4685                	li	a3,1
 7c4:	4629                	li	a2,10
 7c6:	000bb583          	ld	a1,0(s7)
 7ca:	855a                	mv	a0,s6
 7cc:	dfbff0ef          	jal	5c6 <printint>
        i += 2;
 7d0:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 7d2:	8bca                	mv	s7,s2
      state = 0;
 7d4:	4981                	li	s3,0
        i += 2;
 7d6:	bdd9                	j	6ac <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 10, 0);
 7d8:	008b8913          	addi	s2,s7,8
 7dc:	4681                	li	a3,0
 7de:	4629                	li	a2,10
 7e0:	000be583          	lwu	a1,0(s7)
 7e4:	855a                	mv	a0,s6
 7e6:	de1ff0ef          	jal	5c6 <printint>
 7ea:	8bca                	mv	s7,s2
      state = 0;
 7ec:	4981                	li	s3,0
 7ee:	bd7d                	j	6ac <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 7f0:	008b8913          	addi	s2,s7,8
 7f4:	4681                	li	a3,0
 7f6:	4629                	li	a2,10
 7f8:	000bb583          	ld	a1,0(s7)
 7fc:	855a                	mv	a0,s6
 7fe:	dc9ff0ef          	jal	5c6 <printint>
        i += 1;
 802:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 804:	8bca                	mv	s7,s2
      state = 0;
 806:	4981                	li	s3,0
        i += 1;
 808:	b555                	j	6ac <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 10, 0);
 80a:	008b8913          	addi	s2,s7,8
 80e:	4681                	li	a3,0
 810:	4629                	li	a2,10
 812:	000bb583          	ld	a1,0(s7)
 816:	855a                	mv	a0,s6
 818:	dafff0ef          	jal	5c6 <printint>
        i += 2;
 81c:	2489                	addiw	s1,s1,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 81e:	8bca                	mv	s7,s2
      state = 0;
 820:	4981                	li	s3,0
        i += 2;
 822:	b569                	j	6ac <vprintf+0x4a>
        printint(fd, va_arg(ap, uint32), 16, 0);
 824:	008b8913          	addi	s2,s7,8
 828:	4681                	li	a3,0
 82a:	4641                	li	a2,16
 82c:	000be583          	lwu	a1,0(s7)
 830:	855a                	mv	a0,s6
 832:	d95ff0ef          	jal	5c6 <printint>
 836:	8bca                	mv	s7,s2
      state = 0;
 838:	4981                	li	s3,0
 83a:	bd8d                	j	6ac <vprintf+0x4a>
        printint(fd, va_arg(ap, uint64), 16, 0);
 83c:	008b8913          	addi	s2,s7,8
 840:	4681                	li	a3,0
 842:	4641                	li	a2,16
 844:	000bb583          	ld	a1,0(s7)
 848:	855a                	mv	a0,s6
 84a:	d7dff0ef          	jal	5c6 <printint>
        i += 1;
 84e:	2485                	addiw	s1,s1,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 850:	8bca                	mv	s7,s2
      state = 0;
 852:	4981                	li	s3,0
        i += 1;
 854:	bda1                	j	6ac <vprintf+0x4a>
 856:	e06a                	sd	s10,0(sp)
        printptr(fd, va_arg(ap, uint64));
 858:	008b8d13          	addi	s10,s7,8
 85c:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 860:	03000593          	li	a1,48
 864:	855a                	mv	a0,s6
 866:	d43ff0ef          	jal	5a8 <putc>
  putc(fd, 'x');
 86a:	07800593          	li	a1,120
 86e:	855a                	mv	a0,s6
 870:	d39ff0ef          	jal	5a8 <putc>
 874:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 876:	00000b97          	auipc	s7,0x0
 87a:	36ab8b93          	addi	s7,s7,874 # be0 <digits>
 87e:	03c9d793          	srli	a5,s3,0x3c
 882:	97de                	add	a5,a5,s7
 884:	0007c583          	lbu	a1,0(a5)
 888:	855a                	mv	a0,s6
 88a:	d1fff0ef          	jal	5a8 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 88e:	0992                	slli	s3,s3,0x4
 890:	397d                	addiw	s2,s2,-1
 892:	fe0916e3          	bnez	s2,87e <vprintf+0x21c>
        printptr(fd, va_arg(ap, uint64));
 896:	8bea                	mv	s7,s10
      state = 0;
 898:	4981                	li	s3,0
 89a:	6d02                	ld	s10,0(sp)
 89c:	bd01                	j	6ac <vprintf+0x4a>
        putc(fd, va_arg(ap, uint32));
 89e:	008b8913          	addi	s2,s7,8
 8a2:	000bc583          	lbu	a1,0(s7)
 8a6:	855a                	mv	a0,s6
 8a8:	d01ff0ef          	jal	5a8 <putc>
 8ac:	8bca                	mv	s7,s2
      state = 0;
 8ae:	4981                	li	s3,0
 8b0:	bbf5                	j	6ac <vprintf+0x4a>
        if((s = va_arg(ap, char*)) == 0)
 8b2:	008b8993          	addi	s3,s7,8
 8b6:	000bb903          	ld	s2,0(s7)
 8ba:	00090f63          	beqz	s2,8d8 <vprintf+0x276>
        for(; *s; s++)
 8be:	00094583          	lbu	a1,0(s2)
 8c2:	c195                	beqz	a1,8e6 <vprintf+0x284>
          putc(fd, *s);
 8c4:	855a                	mv	a0,s6
 8c6:	ce3ff0ef          	jal	5a8 <putc>
        for(; *s; s++)
 8ca:	0905                	addi	s2,s2,1
 8cc:	00094583          	lbu	a1,0(s2)
 8d0:	f9f5                	bnez	a1,8c4 <vprintf+0x262>
        if((s = va_arg(ap, char*)) == 0)
 8d2:	8bce                	mv	s7,s3
      state = 0;
 8d4:	4981                	li	s3,0
 8d6:	bbd9                	j	6ac <vprintf+0x4a>
          s = "(null)";
 8d8:	00000917          	auipc	s2,0x0
 8dc:	30090913          	addi	s2,s2,768 # bd8 <malloc+0x1f4>
        for(; *s; s++)
 8e0:	02800593          	li	a1,40
 8e4:	b7c5                	j	8c4 <vprintf+0x262>
        if((s = va_arg(ap, char*)) == 0)
 8e6:	8bce                	mv	s7,s3
      state = 0;
 8e8:	4981                	li	s3,0
 8ea:	b3c9                	j	6ac <vprintf+0x4a>
 8ec:	64a6                	ld	s1,72(sp)
 8ee:	79e2                	ld	s3,56(sp)
 8f0:	7a42                	ld	s4,48(sp)
 8f2:	7aa2                	ld	s5,40(sp)
 8f4:	7b02                	ld	s6,32(sp)
 8f6:	6be2                	ld	s7,24(sp)
 8f8:	6c42                	ld	s8,16(sp)
 8fa:	6ca2                	ld	s9,8(sp)
    }
  }
}
 8fc:	60e6                	ld	ra,88(sp)
 8fe:	6446                	ld	s0,80(sp)
 900:	6906                	ld	s2,64(sp)
 902:	6125                	addi	sp,sp,96
 904:	8082                	ret

0000000000000906 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 906:	715d                	addi	sp,sp,-80
 908:	ec06                	sd	ra,24(sp)
 90a:	e822                	sd	s0,16(sp)
 90c:	1000                	addi	s0,sp,32
 90e:	e010                	sd	a2,0(s0)
 910:	e414                	sd	a3,8(s0)
 912:	e818                	sd	a4,16(s0)
 914:	ec1c                	sd	a5,24(s0)
 916:	03043023          	sd	a6,32(s0)
 91a:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 91e:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 922:	8622                	mv	a2,s0
 924:	d3fff0ef          	jal	662 <vprintf>
}
 928:	60e2                	ld	ra,24(sp)
 92a:	6442                	ld	s0,16(sp)
 92c:	6161                	addi	sp,sp,80
 92e:	8082                	ret

0000000000000930 <printf>:

void
printf(const char *fmt, ...)
{
 930:	711d                	addi	sp,sp,-96
 932:	ec06                	sd	ra,24(sp)
 934:	e822                	sd	s0,16(sp)
 936:	1000                	addi	s0,sp,32
 938:	e40c                	sd	a1,8(s0)
 93a:	e810                	sd	a2,16(s0)
 93c:	ec14                	sd	a3,24(s0)
 93e:	f018                	sd	a4,32(s0)
 940:	f41c                	sd	a5,40(s0)
 942:	03043823          	sd	a6,48(s0)
 946:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 94a:	00840613          	addi	a2,s0,8
 94e:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 952:	85aa                	mv	a1,a0
 954:	4505                	li	a0,1
 956:	d0dff0ef          	jal	662 <vprintf>
}
 95a:	60e2                	ld	ra,24(sp)
 95c:	6442                	ld	s0,16(sp)
 95e:	6125                	addi	sp,sp,96
 960:	8082                	ret

0000000000000962 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 962:	1141                	addi	sp,sp,-16
 964:	e422                	sd	s0,8(sp)
 966:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 968:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 96c:	00000797          	auipc	a5,0x0
 970:	6947b783          	ld	a5,1684(a5) # 1000 <freep>
 974:	a02d                	j	99e <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
 976:	4618                	lw	a4,8(a2)
 978:	9f2d                	addw	a4,a4,a1
 97a:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 97e:	6398                	ld	a4,0(a5)
 980:	6310                	ld	a2,0(a4)
 982:	a83d                	j	9c0 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
 984:	ff852703          	lw	a4,-8(a0)
 988:	9f31                	addw	a4,a4,a2
 98a:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 98c:	ff053683          	ld	a3,-16(a0)
 990:	a091                	j	9d4 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 992:	6398                	ld	a4,0(a5)
 994:	00e7e463          	bltu	a5,a4,99c <free+0x3a>
 998:	00e6ea63          	bltu	a3,a4,9ac <free+0x4a>
{
 99c:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 99e:	fed7fae3          	bgeu	a5,a3,992 <free+0x30>
 9a2:	6398                	ld	a4,0(a5)
 9a4:	00e6e463          	bltu	a3,a4,9ac <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 9a8:	fee7eae3          	bltu	a5,a4,99c <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
 9ac:	ff852583          	lw	a1,-8(a0)
 9b0:	6390                	ld	a2,0(a5)
 9b2:	02059813          	slli	a6,a1,0x20
 9b6:	01c85713          	srli	a4,a6,0x1c
 9ba:	9736                	add	a4,a4,a3
 9bc:	fae60de3          	beq	a2,a4,976 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
 9c0:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
 9c4:	4790                	lw	a2,8(a5)
 9c6:	02061593          	slli	a1,a2,0x20
 9ca:	01c5d713          	srli	a4,a1,0x1c
 9ce:	973e                	add	a4,a4,a5
 9d0:	fae68ae3          	beq	a3,a4,984 <free+0x22>
    p->s.ptr = bp->s.ptr;
 9d4:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 9d6:	00000717          	auipc	a4,0x0
 9da:	62f73523          	sd	a5,1578(a4) # 1000 <freep>
}
 9de:	6422                	ld	s0,8(sp)
 9e0:	0141                	addi	sp,sp,16
 9e2:	8082                	ret

00000000000009e4 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 9e4:	7139                	addi	sp,sp,-64
 9e6:	fc06                	sd	ra,56(sp)
 9e8:	f822                	sd	s0,48(sp)
 9ea:	f426                	sd	s1,40(sp)
 9ec:	ec4e                	sd	s3,24(sp)
 9ee:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 9f0:	02051493          	slli	s1,a0,0x20
 9f4:	9081                	srli	s1,s1,0x20
 9f6:	04bd                	addi	s1,s1,15
 9f8:	8091                	srli	s1,s1,0x4
 9fa:	0014899b          	addiw	s3,s1,1
 9fe:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
 a00:	00000517          	auipc	a0,0x0
 a04:	60053503          	ld	a0,1536(a0) # 1000 <freep>
 a08:	c915                	beqz	a0,a3c <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a0a:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a0c:	4798                	lw	a4,8(a5)
 a0e:	08977a63          	bgeu	a4,s1,aa2 <malloc+0xbe>
 a12:	f04a                	sd	s2,32(sp)
 a14:	e852                	sd	s4,16(sp)
 a16:	e456                	sd	s5,8(sp)
 a18:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 a1a:	8a4e                	mv	s4,s3
 a1c:	0009871b          	sext.w	a4,s3
 a20:	6685                	lui	a3,0x1
 a22:	00d77363          	bgeu	a4,a3,a28 <malloc+0x44>
 a26:	6a05                	lui	s4,0x1
 a28:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 a2c:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 a30:	00000917          	auipc	s2,0x0
 a34:	5d090913          	addi	s2,s2,1488 # 1000 <freep>
  if(p == SBRK_ERROR)
 a38:	5afd                	li	s5,-1
 a3a:	a081                	j	a7a <malloc+0x96>
 a3c:	f04a                	sd	s2,32(sp)
 a3e:	e852                	sd	s4,16(sp)
 a40:	e456                	sd	s5,8(sp)
 a42:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 a44:	00000797          	auipc	a5,0x0
 a48:	5cc78793          	addi	a5,a5,1484 # 1010 <base>
 a4c:	00000717          	auipc	a4,0x0
 a50:	5af73a23          	sd	a5,1460(a4) # 1000 <freep>
 a54:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 a56:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
 a5a:	b7c1                	j	a1a <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
 a5c:	6398                	ld	a4,0(a5)
 a5e:	e118                	sd	a4,0(a0)
 a60:	a8a9                	j	aba <malloc+0xd6>
  hp->s.size = nu;
 a62:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 a66:	0541                	addi	a0,a0,16
 a68:	efbff0ef          	jal	962 <free>
  return freep;
 a6c:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
 a70:	c12d                	beqz	a0,ad2 <malloc+0xee>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 a72:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 a74:	4798                	lw	a4,8(a5)
 a76:	02977263          	bgeu	a4,s1,a9a <malloc+0xb6>
    if(p == freep)
 a7a:	00093703          	ld	a4,0(s2)
 a7e:	853e                	mv	a0,a5
 a80:	fef719e3          	bne	a4,a5,a72 <malloc+0x8e>
  p = sbrk(nu * sizeof(Header));
 a84:	8552                	mv	a0,s4
 a86:	a3fff0ef          	jal	4c4 <sbrk>
  if(p == SBRK_ERROR)
 a8a:	fd551ce3          	bne	a0,s5,a62 <malloc+0x7e>
        return 0;
 a8e:	4501                	li	a0,0
 a90:	7902                	ld	s2,32(sp)
 a92:	6a42                	ld	s4,16(sp)
 a94:	6aa2                	ld	s5,8(sp)
 a96:	6b02                	ld	s6,0(sp)
 a98:	a03d                	j	ac6 <malloc+0xe2>
 a9a:	7902                	ld	s2,32(sp)
 a9c:	6a42                	ld	s4,16(sp)
 a9e:	6aa2                	ld	s5,8(sp)
 aa0:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 aa2:	fae48de3          	beq	s1,a4,a5c <malloc+0x78>
        p->s.size -= nunits;
 aa6:	4137073b          	subw	a4,a4,s3
 aaa:	c798                	sw	a4,8(a5)
        p += p->s.size;
 aac:	02071693          	slli	a3,a4,0x20
 ab0:	01c6d713          	srli	a4,a3,0x1c
 ab4:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 ab6:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 aba:	00000717          	auipc	a4,0x0
 abe:	54a73323          	sd	a0,1350(a4) # 1000 <freep>
      return (void*)(p + 1);
 ac2:	01078513          	addi	a0,a5,16
  }
}
 ac6:	70e2                	ld	ra,56(sp)
 ac8:	7442                	ld	s0,48(sp)
 aca:	74a2                	ld	s1,40(sp)
 acc:	69e2                	ld	s3,24(sp)
 ace:	6121                	addi	sp,sp,64
 ad0:	8082                	ret
 ad2:	7902                	ld	s2,32(sp)
 ad4:	6a42                	ld	s4,16(sp)
 ad6:	6aa2                	ld	s5,8(sp)
 ad8:	6b02                	ld	s6,0(sp)
 ada:	b7f5                	j	ac6 <malloc+0xe2>
