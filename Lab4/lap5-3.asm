# Title: Lab 5 Task 3
# Author: Peerawat Pojlertarun 6788091
# Date: 28 Oct 2025
# Description: Do factorial of an input n, and the computed value should not exceed 32 bits.
# Input: 5
# Output: 120
.data
input:	  .asciiz "Enter n: "
out:	  .asciiz "n! = "
nl:   	  .asciiz "\n"
.text
.globl 	main
main:

    	li   $v0, 4
    	la   $a0, input
    	syscall
    	li   $v0, 5
    	syscall
    	move $t0, $v0
    	li   $t1, 1

fact_loop:
    	beqz $t0, done
    	mul  $t1, $t1, $t0
   	addiu $t0, $t0, -1
    	j    fact_loop
    	
done:
    	li   $v0, 4
    	la   $a0, out
    	syscall
    	li   $v0, 1
    	move $a0, $t1
    	syscall
    	li   $v0, 4
    	la   $a0, nl
    	syscall
    	li   $v0, 10
    	syscall

