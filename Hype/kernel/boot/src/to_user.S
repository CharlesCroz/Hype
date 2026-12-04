.org 0

.text

.globl to_user

.section .to_user_s,"ax"
@ moving From system to user mode
@ r0 pointer to first prog .banked registers
to_user:
	ldr sp, [r0]
	ldr lr, [r0, #4]
	ldr ip, [r0, #8]
	msr cpsr, ip
	ldr pc, [r0, #12]

.end
