.section .text
.globl _entry

_entry:
    la t0, s_mode_init
    csrw mepc, t0 
    li t1, 0x1800
    csrc mstatus, t1
    li t2, 0x800
    csrs mstatus, t2
    la t3, m_trap_handler
    csrw mtvec, t3 
    mret

s_trap_handler:
    la t0, user
    csrw sepc, t0
    csrr t1, sstatus
    sret

m_trap_handler:
    la t0, s_trap_handler
    csrw mepc, t0
    mret

s_mode_init:
   la t1, s_trap_handler 
   csrw stvec, t1
   ecall

user:
    li t0, 10
    ecall
