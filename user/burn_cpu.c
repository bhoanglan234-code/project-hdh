#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
int main(int argc, char *argv[]) {
if(argc < 3) {
printf("Su dung thieu tham so! Cu phap: burn_cpu \n");
exit(1);
}
// Chuyen doi tham so tu chuoi sang so nguyen
int loop_million = atoi(argv[1]);
int deadline_ticks = atoi(argv[2]);
printf("[START] Tien trinh PID %d khoi tao voi chu ky tai nang.\n", getpid());
// Goi System Call cua Tuan 3 de chuyen tien trinh thanh Real-time va gan deadline
if(set_deadline(deadline_ticks) < 0) {
printf("[ERROR] Dang ky deadline vao trong Kernel that bai!\n");
exit(1);
}
printf("[PROCESSING] Dang thuc hien vong lap tieu hao CPU...\n");
// Vong lap vo tan co tinh toan kieu volatile de compiler khong tu dong toi uu hoa xoa
volatile uint64 total = 0;
uint64 limit = (uint64)loop_million * 1000000ULL;
for(uint64 i = 0; i < limit; i++) {
total += i;
}
printf("[SUCCESS] Tien trinh PID %d ket thuc an toan trong tam kiem soat.\n", getpid());
exit(0);
}