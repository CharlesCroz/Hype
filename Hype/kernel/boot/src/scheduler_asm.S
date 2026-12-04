.org 0

.text

.globl save_context, restore_context

.section .scheduler_asm_section,"ax"
save_context:
@ r0 is a struct hype_partition_descriptor pointer
@ Saved registers {r0-r12, lr} are at __irq_stack - 14*4 = 56
@ 
@ Move saved r0-r12 to address [r0 + 32 + 4] (&r0.registers)
    add     r0, r0, #36
    ldr     r1, =__irq_stack
    sub     r1, r1, #56
    movs    r2, #13
save_loop:
    ldmia   r1!, {ip}
    stmia   r0!, {ip}
    subs    r2, r2, #1
    bne     save_loop
@ Save banked sp ({sp, lr}^) to [r0], now &r0.banked{.sp, .lr}
    stmia   r0, {sp, lr}^
@ Save SPSR to [r0, #8], aka &r0.banked.cpsr
    mrs     ip, SPSR
    str     ip, [r0, #8]
@ Save SP_irq, aka current program PC
    ldmia   r1, {ip}
    str     ip, [r0, #12]
    bx      lr

restore_context:
    add     r0, r0, #36
    ldr     r1, =__irq_stack
    sub     r1, r1, #56
    movs    r2, #13
restore_loop:
    ldmia   r0!, {ip}
    stmia   r1!, {ip}
    subs    r2, r2, #1
    bne     restore_loop
@ Restore banked sp ({sp, lr}^) to [r0], now &r0.banked{.sp, .lr}
    ldmia   r0, {sp, lr}^
@ Restore [r0], aka &r0.banked.cpsr to SPSR
    ldr     ip, [r0, #8]
    msr     SPSR, ip
@ Restore SP_irq, aka current program PC
    ldr     ip, [r0, #12]
    stmia   r1, {ip}
    bx      lr

@ save_CPSR:
@     mrs ip, APSR
@     str ip, [r0]
@     bx  lr

@ restore_CPSR:
@     ldr ip, [r0]
@     msr APSR, ip
@     bx  lr

@ save_SP:
@     sub     sp, sp, #4
@     stmdb   sp, {sp}^
@     pop     {ip}
@     str     ip, [r0]
@     bx      lr

@ restore_SP:
@     ldr     ip, [r0]
@     push    {ip}
@     ldmia   sp, {sp}^
@     add     sp, sp, #4
@     bx      lr

@ save_LR:
@     sub     sp, sp, #4
@     stmdb   sp, {lr}^
@     pop     {ip}
@     str     ip, [r0]
@     bx      lr

@ restore_LR:
@     ldr     ip, [r0]
@     push    {ip}
@     ldmia   sp, {lr}^
@     add     sp, sp, #4
@     bx      lr

.end
