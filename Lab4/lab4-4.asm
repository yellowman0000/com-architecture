# Title: Lab 4 Task 4
# Author: Peerawat Pojlertarun 6788091
# Date: 28 Oct 2025
# Description: Obtain an array of 10 elements then prints out the sum.
# Input: 1 2 3 4 5 6 7 8 9 10
# Output: 55
.data
arr: .word 0:10
input: .asciiz "Enter a number: "
sum: .asciiz "Sum = "

.text
main:
    la $t0, arr
    li $t1, 0
    li $t2, 10
    li $s0, 0

read_loop:
    li $v0, 4
    la $a0, input
    syscall

    li $v0, 5
    syscall
    sw $v0, 0($t0)

    add $s0, $s0, $v0
    addi $t0, $t0, 4
    addi $t1, $t1, 1
    blt  $t1, $t2, read_loop

    li $v0, 4
    la $a0, sum
    syscall

    li $v0, 1
    move $a0, $s0
    syscall

    li $v0, 10
    syscall
