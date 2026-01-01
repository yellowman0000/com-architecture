# Title: Task 1
# Author: Peerawat Pojlertarun
# Date: 28/08/2025
# Description: Receive the number from user and add by it number
# Input: 5
# Output: 10
.data
################### Data segment #####################
str1:		.asciiz "Enter an integer value: "
str2:		.asciiz "Your result "
################### Code segment #####################
.text
.globl main
main: # main function entry
	li   $v0, 4         # service code for print string
    	la   $a0, str1      # load address of str1 into $a0
    	syscall             # print str1 string
   	li   $v0, 5         # service code for read integer
    	syscall             # read integer input into $v0
    	move $s0, $v0       # save input value in $s0
    	ADD  $s0, $s0, $s0
	li   $v0, 4         # service code for print string
    	la   $a0, str2      # load address of str2 into $a0
    	syscall             # print str2 string
    	li   $v0, 1         # service code for print integer
    	move $a0, $s0       # copy input value
    	syscall             # print integer
    	li   $v0, 10        # service code to exit program
    	syscall             # exit program
