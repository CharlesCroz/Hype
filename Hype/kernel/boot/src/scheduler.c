#include "scheduler.h"
#include "partitions_configuration.h"

extern unsigned int __irq_stack;


void save_context(struct hype_partition_descriptor *spec);
void restore_context(struct hype_partition_descriptor *spec);

#define REG (*(unsigned int *) 0x40000000)

void scheduler(void *param){
    (void) param;
    static unsigned int current_ms   = 0;
    static unsigned int current_slot = 0;

    current_ms += 1;
    if(current_ms >= hype_scheduling[current_slot].to_ms){
        /* Save user registers, SPSR and LR_fiq */
        save_context(&hype_partitions[hype_scheduling[current_slot].partition_id]);

        current_slot++;
        if(current_slot == hype_scheduling_count){
            current_slot = 0;
            current_ms   = 0;
        }

        /* Restore user registers, SPSR and LR_fiq */
        restore_context(&hype_partitions[hype_scheduling[current_slot].partition_id]);

        // _kprintf("\033[13;25H%s   ", hype_partitions[hype_scheduling[current_slot].partition_id].name);
    }
} /* scheduler */
