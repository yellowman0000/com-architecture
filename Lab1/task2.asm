# Title: Task 2
# Author: Peerawat Pojlertarun
# Date: 28/08/2025
# Description: Receive the number from user and then show output. After that , it asks the user what do you want to repeat the program.
# Input: 5
#	 y
# 	 10
#	 y
#	 15
# Output: Enter an integer value: You entered: 5
#	  Repeat [y/n]? 
#	  Enter an integer value: You entered: 10
#	  Repeat [y/n]? 
#	  Enter an integer value: You entered: 15
#	  Repeat [y/n]? 
.data
################### Data segment #####################
str1:		.asciiz "\nEnter an integer value: "
str2:		.asciiz "You entered "
str3:		.asciiz "\nRepeat [y/n]? "
################### Code segment #####################
.text
.globl main
main: # main function entry
	li   $v0, 4         # print string
    	la   $a0, str1
    	syscall

    	li   $v0, 5         # read integer
    	syscall
   	move $s0, $v0       # save input value

    	li   $v0, 4         # print string
    	la   $a0, str2
    	syscall

    	li   $v0, 1         # print integer
    	move $a0, $s0
    	syscall             # print integer
    	
    	li   $v0, 4	    #ask to repeat
    	la   $a0, str3
    	syscall
   
    	li   $v0, 12
    	syscall
    	move $t0, $v0
    	
    	li   $t1, 'y'       # load 'y' into $t1
    	beq  $t0, $t1, main  # if input == 'y', repeat
	
    	li   $v0, 10        # service code to exit program
    	syscall             # exit program
