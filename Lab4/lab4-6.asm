# Title: Lab 4 Task 6
# Author: Peerawat Pojlertarun 6788091
# Date: 26 Oct 2025
# Description: Copy an input text file into an output file. If the input file cannot be opened, print an error message.
# Input: hello.sh
# Output: ERROR! Cannot open input file.
.data
in:  .space 20
out: .space 20
buf: .space 128
err: .asciiz "ERROR! Cannot open input file.\n"
.text
main:
    # read input file name
    li $v0, 8
    la $a0, in
    li $a1, 20
    syscall

    # read output file name
    li $v0, 8
    la $a0, out
    li $a1, 20
    syscall

    # open input file read-only
    li $v0, 13
    la $a0, in
    li $a1, 0
    syscall
    bltz $v0, error
    move $s0, $v0

    # open output file write-create
    li $v0, 13
    la $a0, out
    li $a1, 1
    syscall
    move $s1, $v0

copy_loop:
    li $v0, 14
    move $a0, $s0
    la $a1, buf
    li $a2, 128
    syscall
    blez $v0, close_files
    move $t0, $v0

    li $v0, 15
    move $a0, $s1
    la $a1, buf
    move $a2, $t0
    syscall
    j copy_loop

close_files:
    li $v0, 16
    move $a0, $s0
    syscall

    li $v0, 16
    move $a0, $s1
    syscall

    li $v0, 10
    syscall

error:
    li $v0, 4
    la $a0, err
    syscall
    li $v0,10
    syscall