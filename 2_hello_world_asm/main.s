.data
msg: .asciz "Hello, World!\n"

.text
.globl _start
_start:
    # write syscall
    li a7, 64  # syscall number for write
    li a0, 1   # file descriptor 1 (stdout)
    la a1, msg # address of message string
    li a2, 14  # length of message string
    ecall      # make the system call

    # exit syscall
    li a7, 93  # syscall number for exit
    li a0, 0   # exit status code
    ecall      # make the system call
