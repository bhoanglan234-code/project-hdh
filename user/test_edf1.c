
#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
// Ham gia lap thuc thi tai nang tieu ton CPU
void tai_gia_lap(int nhịp_ticks) {
volatile int v = 0;
// Vong lap tieu hao nang luong tuong duong chu ky yeu cau
for(int i = 0; i < nhịp_ticks * 1300000; i++) {
v += i;
}
}
int main(int argc, char *argv[]) {
printf("--- BAT DAU CHUONG TRINH DO DAC THOI GIAN THUC TEST_EDF ---\n");
// Lay thoi gian bat dau cua toan bo kich ban bang ham uptime() co san cua xv6
int t_bat_dau = uptime();
int pid = fork();
if(pid == 0) {
// TIÊN TRÌNH CON: Thuc hien khai bao thoi gian thuc
int relative_deadline = 30; // Yeu cau hoan thanh trong 30 ticks
int s_ticks = uptime();
if(set_deadline(relative_deadline) < 0) {
printf("[LOI] Khong the dang ky thong so deadline!\n");
exit(1);
}
printf("[TIEN TRINH CON] PID %d bat dau chay tai tick: %d\n", getpid(), s_ticks);
printf("[TIEN TRINH CON] Thoi han can dat (Absolute Deadline): %d\n", s_ticks +
relative_deadline);
// Chay cong viec nang chiem CPU khoang 15-20 ticks
tai_gia_lap(18);
int e_ticks = uptime();
printf("[TIEN TRINH CON] PID %d hoan thanh tai tick: %d\n", getpid(), e_ticks);
// Thong ke ket qua thoi gian thuc cua tien trinh con
if(e_ticks <= (s_ticks + relative_deadline)) {
printf("[KET QUA] KHOI HANH AN TOAN (Thanh cong trong han deadline).\n");
} else {
printf("[KET QUA] TRE HAN DEADLINE (He thong qua tai).\n");
}
exit(0);
}
// Tien trinh cha cho tien trinh con lam xong de don dep tai nguyen
wait(0);
int t_ket_thuc = uptime();
printf("[TONG KET] Kich ban kiem thu ket thuc sau: %d ticks.\n", t_ket_thuc -
t_bat_dau);
printf("--- KET THUC CHUONG TRINH TEST_EDF ---\n");
exit(0);
}