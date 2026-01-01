# Title: Task 1
# Author: Peerawat Pojlertarun
# Date: 09/09/2025
# Description: Ask user to enter two integers to compute A + 2B - 5
# Input: 5, 5
# Output: 10
.data
################### Data segment #####################
input_A: .asciiz "Enter A: "
input_B: .asciiz "Enter B: "
result: .asciiz "Result: "
################### Code segment #####################
.text
.globl main
main: # main function entry
	li $v0, 4
	la $a0, input_A
	syscall 
	li $v0, 5
	syscall 
	move $s0, $v0
	
	li $v0, 4
	la $a0, input_B
	syscall
	li $v0, 5
	syscall
	move $s1, $v0
	
	add $t0, $s1, $s1	# 2B = B + B
	add $t1, $s0, $t0	# A + 2B
	addi $t2, $t1, -5	# -5
	
	li $v0, 4
    	la $a0, result
    	syscall
    	
    	li $v0, 1
    	move $a0, $t2
    	syscall
	

	li $v0, 10
	syscall # system call to exit program