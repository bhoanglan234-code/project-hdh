#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"

int main(void) {
  hello(); // Gọi system call chúng ta vừa tạo
  printf("user: hello() returned, back in user mode\n");
  exit(0);
}
