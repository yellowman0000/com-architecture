# Title: Lab 5 Task 4
# Author: Peerawat Pojlertarun 6788091
# Date: 27 Oct 2025
# Description: Obtain a base number (2 to 10) input and string of numbers, then prints out the unsigned value.
# Input: 4
#	 3
# Output: -26
.data
askr:   .asciiz "Enter radix (2..10): "
asks:   .asciiz "Enter number (digits in given radix): "
buf:    .space 64
ans:    .asciiz "Value = "

.text
main:
    li $v0,4
    la $a0,askr
    syscall

    li $v0,5
    syscall
    move $s0,$v0

    li $v0,4
    la $a0,asks
    syscall

    li $v0,8
    la $a0,buf
    li $a1,64
    syscall

    li $s1,0
    la $t0,buf

loop:
    lb $t1,0($t0)
    beqz $t1,done

    addiu $t1,$t1,-48
    mul $s1,$s1,$s0
    addu $s1,$s1,$t1

    addiu $t0,$t0,1
    j loop

done:
    li $v0,4
    la $a0,ans
    syscall

    li $v0,1
    move $a0,$s1
    syscall

    li $v0,10
    syscall
