# Title: Task 3
# Author: Peerawat Pojlertarun
# Date: 01/09/2025
# Description: Ask user's name and greeting.
# Input: Project
# Output: Hello Project
.data
################### Data segment #####################
input:	.asciiz "Enter your name: "
hello:	.asciiz "Hello "
name: 	.space 10
################### Code segment #####################
.text
.globl main
main: # main function entry
	li $v0, 4	#Print input
    	la $a0, input
    	syscall
    	
    	li $v0, 8	#Read string
    	la $a0, name
    	li $a1, 10
    	syscall
    	
    	li $v0, 4	#Print Hello
    	la $a0, hello
    	syscall
    	
    	li $v0, 4	#Print Name
    	la $a0, name
    	syscall
    	
	li $v0, 10
	syscall # system call to exit program