#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
// Khai bao nguyen mau he thong vua tao o phan B
int get_edf_stats(void);
void lam_viec_nang(int so_vong_lap) {
volatile int x = 0;
for(int i = 0; i < so_vong_lap * 1500000; i++) {
x += i;
}
}
int main(int argc, char *argv[]) {
printf("--- KICH BAN DO DAC CO SO DL SO SANH HIEU NANG ---\n");
int t_start = uptime();
// Tao ra chuoi tap nhiem vu hon hop
for(int i = 0; i < 3; i++) {
int pid = fork();
if(pid == 0) {
// Gan deadline nghiem ngat cho cac tien trinh con
int limit_deadline = 20 + (i * 10);
set_deadline(limit_deadline);
int process_start = uptime();
lam_viec_nang(15); // Chay tai tieu ton CPU
int process_end = uptime();
printf("[METRIC] Tien trinh RT %d - Turnaround Time: %d ticks\n", getpid(),
process_end - process_start);
exit(0);
}
}
// Cho tat ca cac tien trinh con lam xong
for(int i = 0; i < 3; i++) {
wait(0);
}
int t_end = uptime();
printf("[SUMMARY] Tong thoi gian hoan thanh chuoi stress-test: %d ticks\n", t_end -
t_start);
// Goi syscall cua nguoi B de in bang thong ke ty le thanh cong
get_edf_stats();
printf("--- KET THUC CHUONG TRINH DO DAC SO SANH ---\n");
exit(0);
}