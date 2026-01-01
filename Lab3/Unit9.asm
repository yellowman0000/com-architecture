# Title: Assignment Unit 9
# Author: Peerawat Pojlertarun
# Date: 14/10/2025
# Description: Calculate multipication and Division
# Input:1.a = 30 * 2;
#	2.b = 2 * 1;
#	3.c = 0 * 50;
#	4.d = 12 * 35;
#	5.e = 12 / 2;
#	6.f = 81 / 3;
#	7.g = 3565 * 10000;
# Output: LO = 60, HI = 0
# 	  LO = 2, HI = 0
# 	  LO = 0, HI = 0
# 	  LO = 420, HI = 0
# 	  Quotient = 6, Remainder = 0
# 	  Quotient = 27, Remainder = 0
# 	  LO = 35650000, HI = 0
.data
################### Data segment #####################
a: .asciiz "a = 30 * 2     LO = "
b: .asciiz "\nb = 2 * 1      LO = "
c: .asciiz "\nc = 0 * 50     LO = "
d: .asciiz "\nd = 12 * 35    LO = "
e: .asciiz "\ne = 12 / 2     Quotient = "
f: .asciiz "\nf = 81 / 3     Quotient = "
g: .asciiz "\ng = 3565 * 10000    LO = "
remainder: .asciiz ", Remainder = "
Hi: .asciiz ", HI = "
################### Code segment #####################
.text
.globl main
main: # main function entry
	# a = 30 * 2
	li      $t0, 30
    	li      $t1, 2                   
    	mult    $t0, $t1                 
    	mflo    $t2                      
    	mfhi    $t3                      
    	la      $a0, a               
    	li      $v0, 4
    	syscall
    	move    $a0, $t2              
    	li      $v0, 1
    	syscall
    	la      $a0, Hi             
    	li      $v0, 4
    	syscall
    	move    $a0, $t3             
    	li      $v0, 1
    	syscall 
    	
    	# b = 2 * 1
    	li	$t0, 2
    	li	$t1, 1
    	mult	$t0, $t1
    	mflo    $t2
    	mfhi    $t3
    	la      $a0, b
    	li      $v0, 4
    	syscall
    	move    $a0, $t2
    	li      $v0, 1
    	syscall
   	la      $a0, Hi
    	li      $v0, 4
    	syscall
    	move    $a0, $t3
    	li      $v0, 1
    	syscall
    	
    	# c = 0 * 50
    	li      $t0, 0
    	li      $t1, 50
    	mult    $t0, $t1
    	mflo    $t2
    	mfhi    $t3
    	la      $a0, c
    	li      $v0, 4
    	syscall
    	move    $a0, $t2
    	li      $v0, 1
    	syscall
    	la      $a0, Hi
    	li      $v0, 4
    	syscall
    	move    $a0, $t3
    	li      $v0, 1
    	syscall

	# d = 12 * 35
    	li      $t0, 12
    	li      $t1, 35
    	mult    $t0, $t1
    	mflo    $t2
    	mfhi    $t3
    	la      $a0, d
    	li      $v0, 4
    	syscall
    	move    $a0, $t2
    	li      $v0, 1
    	syscall
    	la      $a0, Hi
    	li      $v0, 4
    	syscall
    	move    $a0, $t3
    	li      $v0, 1
    	syscall
    	
    	# e = 12 / 2
    	li      $t0, 12
    	li      $t1, 2
    	div     $t0, $t1
   	mflo    $t2                      
    	mfhi    $t3                      
    	la      $a0, e
    	li      $v0, 4
    	syscall
    	move    $a0, $t2                 
    	li      $v0, 1
    	syscall
    	la      $a0, remainder
    	li      $v0, 4
    	syscall
    	move    $a0, $t3                
    	li      $v0, 1
    	syscall
    	
    	# f = 81 / 3
    	li      $t0, 81
    	li      $t1, 3
    	div     $t0, $t1
    	mflo    $t2
    	mfhi    $t3
    	la      $a0, f
    	li      $v0, 4
    	syscall
    	move    $a0, $t2
    	li      $v0, 1
    	syscall
    	la      $a0, remainder
    	li      $v0, 4
    	syscall
    	move    $a0, $t3
    	li      $v0, 1
    	syscall
    	
    	# g = 3565 * 10000
    	li      $t0, 3565
    	li      $t1, 10000
    	mult    $t0, $t1                 
    	mflo    $t2
    	mfhi    $t3
    	la      $a0, g
    	li      $v0, 4
    	syscall
    	move    $a0, $t2                  
    	li      $v0, 1
    	syscall
    	la      $a0, Hi
    	li      $v0, 4
    	syscall
    	move    $a0, $t3                  
    	li      $v0, 1
    	syscall

    	# Exit program
    	li      $v0, 10
    	syscall