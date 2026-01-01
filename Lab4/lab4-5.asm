# Title: Lab 4 Task 5
# Author: Peerawat Pojlertarun 6788091
# Date: 28 Oct 2025
# Description: makes an nxn dynamic array with values implemented by n.
# Input: 10
# Output: 0 1 3 6 10 15 21 28 36 45 
# 	  1 4 10 20 35 56 84 120 165 220 
#	  3 10 24 49 90 153 245 374 549 780 
#	  6 20 49 104 201 362 616 1000 1560 2352 
#	  10 35 90 201 410 781 1407 2418 3990 6355 
#	  15 56 153 362 781 1572 2990 5420 9423 15792 
#	  21 84 245 616 1407 2990 5992 11425 20862 36669 
#	  28 120 374 1000 2418 5420 11425 22864 43741 80426 
#	  36 165 549 1560 3990 9423 20862 43741 87498 167941 
#	  45 220 780 2352 6355 15792 36669 80426 167941 335900
#	   
#	 
.data
input: .asciiz "Enter n: "

.text
main:
    li $v0, 4
    la $a0, input
    syscall

    li $v0, 5
    syscall
    move $s1, $v0

    mul $a0, $s1, $s1
    sll $a0, $a0, 2
    li $v0, 9
    syscall
    move $s0, $v0

    li $t0, 0            # i loop
row_loop:
    li $t1, 0            # j loop
col_loop:
    # a[i][j] = i+j
    add $t2, $t0, $t1
    
    # if (i>0): add a[i-1][j]
    bgtz $t0, add_up
skip_up:
    j check_left
add_up:
    addi $t3, $t0, -1
    mul $t3, $t3, $s1
    add $t3, $t3, $t1
    sll $t3, $t3, 2
    add $t3, $t3, $s0
    lw  $t4, 0($t3)
    add $t2, $t2, $t4

check_left:
    # if (j>0): add left
    bgtz $t1, add_left
skip_left:
    j store
add_left:
    mul $t3, $t0, $s1
    add $t3, $t3, $t1
    addi $t3, $t3, -1
    sll $t3, $t3, 2
    add $t3, $t3, $s0
    lw  $t4, 0($t3)
    add $t2, $t2, $t4

store:
    mul $t3, $t0, $s1
    add $t3, $t3, $t1
    sll $t3, $t3, 2
    add $t3, $t3, $s0
    sw $t2, 0($t3)

    li $v0,1
    move $a0,$t2
    syscall

    li $v0,11
    li $a0,' '
    syscall

    addi $t1,$t1,1
    blt $t1,$s1,col_loop

    li $v0,11
    li $a0,'\n'
    syscall

    addi $t0,$t0,1
    blt $t0,$s1,row_loop

    li $v0,10
    syscall