# Title: Lab 5 Task 1
# Author: Daranpob Sianghen 6788185
# Date: 27 Oct 2025
# Description: Performs multiplication and prints out LO and HI values. 
# Output(In Registers table): a) hi = $s0 = 0x00000001
#	     			 lo = $s1 = 0x3fc79c3d
#	  		      b) hi = $s2 = 0x00000001
#	     			 lo = $s3 = 0x3fc79c3d
.text
.globl main
main:

    	# multu
    	li   $t0, 98765
    	li   $t1, 54321
    	multu $t0, $t1
    	mfhi $s0
    	mflo $s1    

    	# mult
    	li   $t0, -98765
    	li   $t1, -54321
    	mult $t0, $t1
    	mfhi $s2
    	mflo $s3

    	li $v0, 10
    	syscall