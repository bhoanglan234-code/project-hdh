#include "types.h"
#include "riscv.h"
#include "defs.h"
#include "param.h"
#include "memlayout.h"
#include "spinlock.h"
#include "proc.h"
#include "vm.h"

uint64
sys_exit(void)
{
  int n;
  argint(0, &n);
  kexit(n);
  return 0; // not reached
}

uint64
sys_getpid(void)
{
  return myproc()->pid;
}

uint64
sys_fork(void)
{
  return kfork();
}

uint64
sys_wait(void)
{
  uint64 p;
  argaddr(0, &p);
  return kwait(p);
}

uint64
sys_sbrk(void)
{
  uint64 addr;
  int t;
  int n;

  argint(0, &n);
  argint(1, &t);
  addr = myproc()->sz;

  if (t == SBRK_EAGER || n < 0) {
    if (growproc(n) < 0) {
      return -1;
    }
  } else {
    // Lazily allocate memory for this process: increase its memory
    // size but don't allocate memory. If the processes uses the
    // memory, vmfault() will allocate it.
    if (addr + n < addr)
      return -1;
    if (addr + n > TRAPFRAME)
      return -1;
    myproc()->sz += n;
  }
  return addr;
}

uint64
sys_pause(void)
{
  int n;
  uint ticks0;

  argint(0, &n);
  if (n < 0)
    n = 0;
  acquire(&tickslock);
  ticks0 = ticks;
  while (ticks - ticks0 < n) {
    if (killed(myproc())) {
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
  }
  release(&tickslock);
  return 0;
}

uint64
sys_kill(void)
{
  int pid;

  argint(0, &pid);
  return kkill(pid);
}

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
  uint xticks;

  acquire(&tickslock);
  xticks = ticks;
  release(&tickslock);
  return xticks;
}

uint64
sys_set_deadline(void)
{
  int ticks_to_deadline;
  // Lay tham so so nguyen dau tien truyen vao tu user
  argint(0, &ticks_to_deadline);

  if(ticks_to_deadline <= 0)
    return -1;

  struct proc *p = myproc();
  acquire(&p->lock);
  p->is_realtime = 1;
  p->arrival_time = ticks; // Su dung bien ticks toan cuc cua xv6
  p->deadline = ticks + (uint64)ticks_to_deadline; // Dat moc Absolute Deadline
  release(&p->lock);
  // Them vao truoc lenh return 0 cua ham sys_set_deadline()
  global_rt_procs_count++;
  return 0;
}
uint64 sys_get_edf_stats(void)
{
extern uint64 global_rt_procs_count;
extern uint64 global_missed_deadlines;
printf("\n=== HE THONG THONG KE BO LAP LICH REAL-TIME EDF ===\n");
printf("Tong so tien trinh Real-time da tiep nhan: %lu\n", global_rt_procs_count);
printf("Tong so lan vi pham tre han (Missed Deadlines): %lu\n", global_missed_deadlines);
if(global_rt_procs_count > 0) {
int tile_thanh_cong = ((global_rt_procs_count - global_missed_deadlines) * 100) /
global_rt_procs_count;
printf("Ty le hoan thanh dung han dat duoc: %d%%\n", tile_thanh_cong);
}
printf("===================================================\n");
return 0;
}