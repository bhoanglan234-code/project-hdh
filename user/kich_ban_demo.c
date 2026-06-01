#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
int main(int argc, char *argv[]) {
    printf("===================================================\n");
    printf(" VIDEO DEMO: DO AN BO LAP LICH REAL-TIME EDF \n");
    printf("===================================================\n");
    printf("[BUOC 1] Thu nghiem tinh nang chan tham so dau vao sai quy tac...\n");
if(set_deadline(-5) < 0) {
    printf("-> [KET QUA OK] Hat nhan da tu choi nhan deadline am -5 ticks.\n\n");
    }
    printf("[BUOC 2] Kich dong chuong trinh test do dac de xuat metric...\n");
    printf("-> He thong sap sua goi chuong trinh 'compare_sched' de bop nghet CPU.\n");
    printf("-> Thoi gian thuc nghiem se duoc luu vet qua he thong uptime().\n\n");
    printf("[CHUYEN TIEP] Dang tai mo hinh du lieu thong ke...\n");
    printf("===================================================\n");
// Tu dong chuyen tiep qua chay file compare_sched de quay video log sach se
char *args[] = {"compare_sched", 0};
exec("compare_sched", args);
exit(0);
}