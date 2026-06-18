.data
#
menu: .asciiz "\n=== Rock Paper Scissors ===\n1. Rock\n2. Paper\n3. Scissors\n\nEnter Choice: "
msg:  .asciiz "\nYou entered: "

.text
.globl main

main:
    # Print menu
    li $v0, 4
    la $a0, menu
    syscall

    # Read integer
    li $v0, 5
    syscall

    move $t0, $v0

    # Print message
    li $v0, 4
    la $a0, msg
    syscall

    # Print entered number
    li $v0, 1
    move $a0, $t0
    syscall

    # Exit
    li $v0, 10
    syscall