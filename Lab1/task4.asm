# Title: Task 4
# Author: Peerawat Pojlertarun
# Date: 03/09/2025
# Description: compute s = (a + b) - ( c + 101)
# Input: a = 5, b = 10, c = -30
# Output: -56
.data
################### Data segment #####################
a_input:	.asciiz "Enter a: "
b_input:	.asciiz "Enter b: "
c_input: 	.asciiz "Enter c: "
result:		.asciiz "Result: "
################### Code segment #####################
.text
.globl main
main: # main function entry
	li $v0, 4	#Print a_input
    	la $a0, a_input
    	syscall
    
    	li $v0, 5	#Receive a
    	syscall
    	move $s0, $v0
    	
    	li $v0, 4	#Print b_input
    	la $a0, b_input
    	syscall
    	
    	li $v0, 5	#Receive b
    	syscall
    	move $s1, $v0
    	
    	li $v0, 4	#Print c_input
    	la $a0, c_input
    	syscall
    	
    	li $v0, 5	#Receive c
    	syscall
    	move $s2, $v0
    	
    	add $t0, $s0, $s1	#t0 = a + b = 5 + 10
    	add $t1, $s2, 101	#t1 = c + 101 = -30 + 101
    	sub $s3, $t0, $t1	#s3 = t0 - t1 = 15 - 71 = -56
    	
    	li $v0, 4	#Print Result
    	la $a0, result
    	syscall
    	
    	li $v0, 1
    	move $a0, $s3
    	syscall
    	
	li $v0, 10
	syscall # system call to exit program
##################Answer#######################
#a.) s = -56
#b.) I used "sub" to compute, and result register in $s3
#c.) 0x00400050c
#d.) in $s3 ---> -56 in decimal, 0xffffffc8 in hexadecimal
