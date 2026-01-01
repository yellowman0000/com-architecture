# Title: Task 5
# Author: Peerawat Pojlertarun
# Date: 03/09/2025
# Description: compare two integer and print it if equal or not.
# Input: 12, 12
# Output: equal
.data
################### Data segment #####################
input_1:	.asciiz "Enter first integer: "
input_2:	.asciiz "Enter second integer: "
equal:		.asciiz "Equal\n"
not_equal:	.asciiz "Not Equal\n"
################### Code segment #####################
.text
.globl main
main: # main function entry
	li $v0, 4
	la $a0, input_1
	syscall
	
	li $v0, 5
    	syscall
    	move $s0, $v0
    	
    	li $v0, 4
	la $a0, input_2
	syscall
	
	li $v0, 5
    	syscall
    	move $s1, $v0
    	
    	beq $s0, $s1, print_equal
    	
print_neq:
    	li $v0, 4
    	la $a0, not_equal
    	syscall
    	j exit

print_equal:
    	li $v0, 4
    	la $a0, equal
    	syscall

exit:
	li $v0, 10
	syscall # system call to exit program

