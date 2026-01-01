# Title: Task 5
# Author: Peerawat Pojlertarun
# Date: 10/09/2025
# Description: Receive a interger and bit position to shift bit value.
# Input: 50, 25
# Output: 0
.data
################### Data segment #####################
input:		.asciiz "Enter an integer: "
position:	.asciiz "Enter a bit position(0-31): "
value:		.asciiz "Bit value: "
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
	
	li $v0, 4
	la $a0, position
	syscall
	li $v0, 5
	syscall
	move $s1, $v0
	
	srlv $t0, $s0, $s1	# Shifing right
	andi $t0, $t0, 1	# get only last bit
	
	li $v0, 4
	la $a0, value
	syscall
	li $v0, 1
	move $a0, $t0
	syscall
	

	li $v0, 10
	syscall # system call to exit program