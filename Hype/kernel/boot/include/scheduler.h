#ifndef __PROT_SCHEDULER
#define __PROT_SCHEDULER

#define PROC_REG_COUNT 14
#define PROC_REG_R0    0
#define PROC_REG_R1    1
#define PROC_REG_R2    2
#define PROC_REG_R3    3
#define PROC_REG_R4    4
#define PROC_REG_R5    5
#define PROC_REG_R6    6
#define PROC_REG_R7    7
#define PROC_REG_R8    8
#define PROC_REG_R9    9
#define PROC_REG_SL    10
#define PROC_REG_FP    11
#define PROC_REG_IP    12
#define PROC_REG_LR    13


void scheduler(void *param);

#endif // ifndef __PROT_SCHEDULER
