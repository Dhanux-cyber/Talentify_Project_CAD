.data
#
menu: .asciiz "\n=== Rock Paper Scissors ===\n1. Rock\n2. Paper\n3. Scissors\n\nEnter Choice: "
invalid:    .asciiz "Invalid choice! Please enter 1, 2, or 3.\n"
choiceMsg:  .asciiz "Your choice is stored successfully.\n"


rockMsg: .asciiz "\nYou chose Rock\n"
paperMsg: .asciiz "\nYou chose Paper\n"
scissorMsg: .asciiz "\nYou chose Scissors\n"

.text
.globl main

main:
getChoice:

    # Display menu
    li $v0, 4
    la $a0, menu
    syscall

    # Read integer input
    li $v0, 5
    syscall

    # Store user choice
    move $t0, $v0

    # Validate choice >= 1
    blt $t0, 1, invalidInput

    # Validate choice <= 3
    bgt $t0, 3, invalidInput

    # Check user choice
    li $t1, 1
    beq $t0, $t1, printRock

    li $t1, 2
    beq $t0, $t1, printPaper

    li $t1, 3
    beq $t0, $t1, printScissors


invalidInput:

    li $v0, 4
    la $a0, invalid
    syscall

    j getChoice

printRock:

    li $v0, 4
    la $a0, rockMsg
    syscall

    j exit

printPaper:

    li $v0, 4
    la $a0, paperMsg
    syscall

    j exit

printScissors:

    li $v0, 4
    la $a0, scissorMsg
    syscall

    j exit

exit:
    li $v0, 10
    syscall