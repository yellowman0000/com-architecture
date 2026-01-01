# Title: Lab 5 Task 6
# Author: Peerawat Pojlertrarun 6788091
# Date: 28 Oct 2025
# Description: Receives integer x and y inputs then prints out x divided by y result in form of a.b, 
#	       where b is fractional part with atmost 8 decimal points. 
# Input: 32
#	 6
# Output: 5.33333333
.data
input_x: .asciiz "Enter x (int): "
input_y: .asciiz "Enter y (int, nonzero): "
dot:  .asciiz "."
nl:   .asciiz "\n"
negc: .asciiz "-"

.text
main:
    # read x
    li $v0,4
    la $a0,input_x
    syscall
    li $v0,5
    syscall
    move $s0,$v0 

    # read y
    li $v0,4
    la $a0,input_y
    syscall
    li $v0,5
    syscall
    move $s1,$v0 

    # handle sign
    move $t7,$zero
    bltz $s0,negx
skip_negx:
    bgez $s1,abs_done
negy:
    xori $t7,$t7,1
    subu $s1,$zero,$s1
    j abs_done
negx:
    xori $t7,$t7,1
    subu $s0,$zero,$s0
    bltz $s1,negy
abs_done:

    # integer part a = x / y ; remainder r = x % y
    divu $s0,$s1
    mflo $t0
    mfhi $t1 

    # print sign if negative and a==0 then still need '-' before output
    beqz $t7,print_a
    li $v0,4
    la $a0,negc
    syscall

print_a:
    li $v0,1
    move $a0,$t0
    syscall

    li $v0,4
    la $a0,dot
    syscall

    # print 8 fractional digits
    li $t2,8
frac_loop:
    beqz $t2,done
    # r = r * 10
    li $t3,10
    mul $t1,$t1,$t3

    # digit = r / y ; r = r % y
    divu $t1,$s1
    mflo $t4
    mfhi $t1

    # print digit
    li $v0,11
    addiu $a0,$t4,48
    syscall

    addi $t2,$t2,-1
    j frac_loop

done:
    li $v0,4
    la $a0,nl
    syscall

    li $v0,10
    syscall