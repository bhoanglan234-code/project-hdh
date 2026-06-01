#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
int main(int argc, char *argv[]) {
printf("--- BAT DAU KIEM TRA SYSTEM CALL SET_DEADLINE ---\n");
// Kiem tra 1: Truyen tham so hop le (50 ticks)
printf("Kiem tra 1: Truyen tham so hop le (50 ticks)\n");
if(set_deadline(50) == 0) {
printf("[THANH CONG] Da dang ky deadline 50 ticks cho tien trinh nay.\n");
} else {
printf("[THAT BAI] Khong the dang ky deadline hop le.\n");
}
// Kiem tra 2: Truyen tham so khong hop le (so am)
printf("Kiem tra 2: Truyen tham so khong hop le (so am -10 ticks)\n");
if(set_deadline(-10) < 0) {
printf("[THANH CONG] He thong da chan tham so am dung nhu ky vong.\n");
} else {
printf("[THAT BAI] He thong cho phep nhan deadline am (LOI KIEN TRUC).\n");
}
printf("--- KET THUC KIEM TRA SYSTEM CALL ---\n");
exit(0);
}