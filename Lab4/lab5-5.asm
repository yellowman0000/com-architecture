# Title: Lab 5 Task 5
# Author: Peerawat Pojlertarun 6788091
# Date: 28 Oct 2025
# Description: Obtain an unsigned number input and radix, then prints out the original value.
# Input: 2
#	 2
# Output: 10
.data
askn: .asciiz "Enter unsigned integer: "
askr: .asciiz "Enter radix (2..10): "
out:  .space  40        # enough for 32 digits + sign + '\0'
nl:   .asciiz "\n"

.text
main:
    li $v0,4
    la $a0,askn
    syscall

    li $v0,5
    syscall
    move $s0,$v0

    li $v0,4
    la $a0,askr
    syscall

    li $v0,5
    syscall
    move $s1,$v0 
   
    la $t0,out
    addiu $t0,$t0,39
    sb $zero,0($t0)
    addiu $t0,$t0,-1

    beqz $s0,print_zero

loop:
    beqz $s0,print_str
    divu $s0,$s1
    mflo $s0  
    mfhi $t2      

    addiu $t2,$t2,48
    sb $t2,0($t0)
    addiu $t0,$t0,-1
    j loop

print_zero:
    li $t2,'0'
    sb $t2,0($t0)

print_str:
    addiu $t0,$t0,1
    li $v0,4
    move $a0,$t0
    syscall

    li $v0,4
    la $a0,nl
    syscall

    li $v0,10
    syscall