#ifndef HYPE_AUTOGEN_HEADER
#define HYPE_AUTOGEN_HEADER

struct hype_partition_descriptor
{
    const char name[32];
    const void *mmu_table_loc;
    unsigned int registers[13];
    struct banked {
        unsigned int sp;
        unsigned int lr;
        unsigned int cpsr;
        unsigned int pc;
    } banked;
};

extern struct hype_partition_descriptor hype_partitions[];
extern const unsigned int hype_partitions_count;

struct hype_scheduling_slot {
    unsigned int partition_id;
    unsigned int from_ms;
    unsigned int to_ms;
};

extern const struct hype_scheduling_slot hype_scheduling[];
extern const unsigned int hype_scheduling_count;


#endif
