
// #include "kernel/types.h"
// #include "kernel/stat.h"
// #include "user/user.h"
// // Ham tieu hao tai CPU nang luu y khong bi compiler xoa bo ma lenh
// void xu_ly_nang(int so_ticks) {
// volatile int danh_ba = 0;
// for(int i = 0; i < so_ticks * 1600000; i++) {
// danh_ba += i;
// }
// }
// int main(int argc, char *argv[]) {
// printf("--- BAT DAU KICH BAN KIEM THU QUA TAI DEADLINE FAILURE ---\n");
// // Sinh ra dong thoi 4 tien trinh con Real-time de bóp nghet CPU core
// for(int i = 0; i < 4; i++) {
// int pid = fork();
// if(pid == 0) {
// // Moi tien trinh con doi hoi thoi han cuc ky ngat ngheo (chi 8 ticks)
// if(set_deadline(8) < 0) {
// printf("[ERROR] Khong the set hang thoi gian\n");
// exit(1);
// }
// printf("[KHOI TAO] Tien trinh con %u bat dau dang ky sdt deadline 8 ticks\n", i);
// // Cho chay nang vuot qua nang luc cua CPU (tieu ton tam 20 ticks)
// xu_ly_nang(20);
// printf("[FINISHED] Tien trinh con %u ket thuc cong viec\n", i);
// exit(0);
// }
// }
// // Tien trinh cha don doc cho doi thu hoi toan bo luong con
// for(int i = 0; i < 4; i++) {
// wait(0);
// }
// printf("--- KET THUC KICH BAN KIEM THU QUA TAI ---\n");
// exit(0);
// }
// #include "kernel/types.h"
// #include "kernel/stat.h"
// #include "user/user.h"
// // Ham tieu hao tai CPU nang luu y khong bi compiler xoa bo ma lenh
// void xu_ly_nang(int so_ticks) {
// volatile int danh_ba = 0;
// for(int i = 0; i < so_ticks * 1600000; i++) {
// danh_ba += i;
// }
// }
// int main(int argc, char *argv[]) {
// printf("--- START DEADLINE FAILURE OVERLOAD TEST ---\n");
// // Sinh ra dong thoi 4 tien trinh con Real-time de bop nghet CPU core
// for(int i = 0; i < 4; i++) {
// int pid = fork();
// if(pid == 0) {
// // Moi tien trinh con doi hoi thoi han cuc ky ngat ngheo (chi 8 ticks)
// if(set_deadline(😎 < 0) {
// printf("[ERROR] set_deadline failed\n");
// exit(1);
// }
// // Cho tien trinh vuot qua moc deadline truoc khi tiep tuc chay CPU
// pause(9);
// // Cho chay nang vuot qua nang luc cua CPU (tieu ton tam 20 ticks)
// xu_ly_nang(20);
// exit(0);
// }
// }
// // Tien trinh cha don doc cho doi thu hoi toan bo luong con
// for(int i = 0; i < 4; i++) {
// wait(0);
// }
// get_edf_stats();
// printf("--- END DEADLINE FAILURE OVERLOAD TEST ---\n");
// exit(0);
// }
#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
// Ham tieu hao tai CPU nang luu y khong bi compiler xoa bo ma lenh
void xu_ly_nang(int so_ticks) {
volatile int danh_ba = 0;
for(int i = 0; i < so_ticks * 1600000; i++) {
danh_ba += i;
}
}
int main(int argc, char *argv[]) {
printf("--- START DEADLINE FAILURE OVERLOAD TEST ---\n");
// Sinh ra dong thoi 4 tien trinh con Real-time de bop nghet CPU core
for(int i = 0; i < 4; i++) {
int pid = fork();
if(pid == 0) {
// Moi tien trinh con doi hoi thoi han cuc ky ngat ngheo (chi 8 ticks)
if(set_deadline(8) < 0) {
printf("[ERROR] set_deadline failed\n");
exit(1);
}
// Cho tien trinh vuot qua moc deadline truoc khi tiep tuc chay CPU
pause(9);
// Cho chay nang vuot qua nang luc cua CPU (tieu ton tam 20 ticks)
xu_ly_nang(20);
exit(0);
}
}
// Tien trinh cha don doc cho doi thu hoi toan bo luong con
for(int i = 0; i < 4; i++) {
wait(0);
}
get_edf_stats();
printf("--- END DEADLINE FAILURE OVERLOAD TEST ---\n");
exit(0);
}
