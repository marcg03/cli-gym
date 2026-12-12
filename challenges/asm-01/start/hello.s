    .globl _start
    .text
_start:
    mov $1, %rax          # write(
    mov $1, %rdi          #   stdout,
    lea msg(%rip), %rsi   #   msg,
    mov $len, %rdx        #   len)
    syscall
    mov $60, %rax         # exit(
    mov $0, %rdi          #   0)
    syscall

    .section .rodata
msg:
    .ascii "hello from assembly\n"
    len = . - msg
