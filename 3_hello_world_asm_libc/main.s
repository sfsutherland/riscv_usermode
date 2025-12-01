.section .data
msg: .asciz "Hello, World!\n"
msg2: .asciz "%d bytes written\n"

.section .text
.globl main
main:
    # printf("%d bytes written\n", printf("Hello, World!\n"));
    la a0, msg
    call printf

    mv a1, a0  # move return val (bytes printed) into arg2
    la a0, msg2
    call printf

    # exit syscall
    #li a7, 93  # syscall number for exit
    li a0, 0   # exit status code
    #ecall      # make the system call
    call exit
