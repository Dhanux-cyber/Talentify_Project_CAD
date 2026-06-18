.data
#
menu: .asciiz "\n=== Rock Paper Scissors ===\n1. Rock\n2. Paper\n3. Scissors\n\nEnter Choice: "

.text
.globl main

main:
    li $v0, 4
    la $a0, menu
    syscall

    li $v0, 5
    syscall

    move $t0, $v0

    li $v0, 10
    syscall