# Title: Task 6
# Author: Peerawat Pojlertarun
# Date: 10/09/2025
# Description: Receive an interger and then multiply by 24.5
# Input: 1000
# Output: 2450
.data
################### Data segment #####################
input:	.asciiz "Enter an integer: "
result:	.asciiz "Result: "
################### Code segment #####################
.text
.globl main
main: # main function entry
	li $v0, 4
	la $a0, input
	syscall
	li $v0, 5
	syscall
	move $s0, $v0
	
	li $t0, 49		# multiply by 49
	mul $t1, $s0, $t0
	li $t0, 2		#divided by by 2 (49/2 = 24.5)
	div $t1, $t1, $t0

	li $v0, 4
	la $a0, result
	syscall
	li $v0, 1
	move $a0, $t1
	syscall

	li $v0, 10
	syscall # system call to exit program