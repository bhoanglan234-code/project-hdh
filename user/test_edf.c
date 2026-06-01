// #include "kernel/types.h"
// #include "kernel/stat.h"
// #include "user/user.h"
// // Hàm giả lập tạo tải tính toán nặng bằng vòng lặp tiêu tốn CPU
// void burn_cpu(int ticks_count) {
// // Thực hiện một vòng lặp lớn để tiêu hao thời gian tương đương ticks_count
// volatile int a = 0;
// for(int i = 0; i < ticks_count * 1200000; i++) {
// a += i;
// }
// }
// int main(int argc, char *argv[]) {
// printf("--- BAT DAU KICH BAN BO LAP LICH EDF ---\n");
// int pid1 = fork();
// if(pid1 == 0) {
// // TIẾN TRÌNH CON 1: Deadline rất gấp (25 ticks)
// if(set_deadline(25) < 0) {
// printf("Loi cau hinh set_deadline cho P1\n");
// exit(1);
// }
// printf("[Khoi tao] tien trinh P1 (PID %d) - Khai bao Deadline: 25 ticks\n", getpid());
// burn_cpu(15); // Cần chạy khoảng 15 ticks tính toán
// printf("[Hoan thanh] Tien trinh P1 da xu ly xong an toan!\n");
// exit(0);
// }
// int pid2 = fork();
// if(pid2 == 0) {
// // TIẾN TRÌNH CON 2: Deadline thoải mái hơn (80 ticks)
// if(set_deadline(80) < 0) {
// printf("Loi cau hinh set_deadline cho P2\n");
// exit(1);
// }
// printf("[Khoi tao] Tien trinh P2 (PID %d) - Khai bao Deadline: 80 ticks\n", getpid());
// burn_cpu(40); // Cần chạy khoảng 40 ticks tính toán nặng
// printf("[Hoan thanh] Tien trinh P2 da xu ly xong an toan!\n");
// exit(0);
// }
// // Tiến trình cha chờ cả hai tiến trình con kết thúc để tổng hợp kết quả
// wait(0);
// wait(0);
// printf("--- KET THUC BAN KIEM THU ---\n");
// exit(0);
// }
#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"

struct test_event {
int process_no;
int pid;
int deadline;
int status;
};

// Ham gia lap tao tai tinh toan nang bang vong lap tieu ton CPU
void burn_cpu(int ticks_count) {
// Thuc hien mot vong lap lon de tieu hao thoi gian tuong duong ticks_count
volatile int a = 0;
for(int i = 0; i < ticks_count * 1200000; i++) {
a += i;
}
}
int main(int argc, char *argv[]) {
printf("--- START EDF SCHEDULER TEST ---\n");
int fds[2];
if(pipe(fds) < 0) {
printf("Error: cannot create event pipe\n");
exit(1);
}
int pid1 = fork();
if(pid1 == 0) {
close(fds[0]);
// TIEN TRINH CON 1: Deadline rat gap (25 ticks)
if(set_deadline(25) < 0) {
	struct test_event ev;
	ev.process_no = 1;
	ev.pid = getpid();
	ev.deadline = 25;
	ev.status = -1;
	write(fds[1], &ev, sizeof(ev));
	close(fds[1]);
exit(1);
}
struct test_event ev;
ev.process_no = 1;
ev.pid = getpid();
ev.deadline = 25;
ev.status = 0;
write(fds[1], &ev, sizeof(ev));
burn_cpu(15); // Can chay khoang 15 ticks tinh toan
ev.status = 1;
write(fds[1], &ev, sizeof(ev));
close(fds[1]);
exit(0);
}
int pid2 = fork();
if(pid2 == 0) {
close(fds[0]);
// TIEN TRINH CON 2: Deadline thoai mai hon (80 ticks)
if(set_deadline(80) < 0) {
	struct test_event ev;
	ev.process_no = 2;
	ev.pid = getpid();
	ev.deadline = 80;
	ev.status = -1;
	write(fds[1], &ev, sizeof(ev));
	close(fds[1]);
exit(1);
}
struct test_event ev;
ev.process_no = 2;
ev.pid = getpid();
ev.deadline = 80;
ev.status = 0;
write(fds[1], &ev, sizeof(ev));
burn_cpu(40); // Can chay khoang 40 ticks tinh toan nang
ev.status = 1;
write(fds[1], &ev, sizeof(ev));
close(fds[1]);
exit(0);
}
close(fds[1]);
// Tien trinh cha cho ca hai tien trinh con ket thuc de tong hop ket qua
wait(0);
wait(0);
struct test_event ev;
while(read(fds[0], &ev, sizeof(ev)) == sizeof(ev)) {
if(ev.status == -1) {
printf("Error: set_deadline failed for P%d\n", ev.process_no);
} else if(ev.status == 0) {
printf("[Init] Process P%d (PID %d) - Deadline: %d ticks\n", ev.process_no, ev.pid, ev.deadline);
} else {
printf("[Done] Process P%d completed safely.\n", ev.process_no);
}
}
close(fds[0]);
printf("--- END EDF SCHEDULER TEST ---\n");
exit(0);
}