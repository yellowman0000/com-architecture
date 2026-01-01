# Title: Task 2
# Author: Peerawat Pojlertarun
# Date: 09/09/2025
# Description: prints out $s3 to $s6 from instructions
# Input:
# Output: $s3, $s4, $s5, $s6
.data
################### Data segment #####################
s3: .asciiz "\n$s3 = "
s4: .asciiz "\n$s4 = "
s5: .asciiz "\n$s5 = "
s6: .asciiz "\n$s6 = "
################### Code segment #####################
.text
.globl main
main: # main function entry
	li $s1, 0x12345678
    	li $s2, 0xffff9a00
    	
    	and $s3, $s1, $s2
    	or  $s4, $s1, $s2
    	xor $s5, $s1, $s2
	nor $s6, $s1, $s2
	
	#s3
	li $v0, 4
    	la $a0, s3
    	syscall
    	li $v0, 1
    	move $a0, $s3
    	syscall
    	
    	#s4
	li $v0, 4
    	la $a0, s4
    	syscall
    	li $v0, 1
    	move $a0, $s4
    	syscall
    	
	#s5
	li $v0, 4
    	la $a0, s5
    	syscall
    	li $v0, 1
    	move $a0, $s5
    	syscall
    	
	#s6
	li $v0, 4
    	la $a0, s6
    	syscall
    	li $v0, 1
    	move $a0, $s6
    	syscall

	li $v0, 10
	syscall # system call to exit program