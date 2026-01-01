# Title: Lab 4 Task 1-3
# Author: Peerawat Pojlertarun 6788091
# Date: 27 Oct 2025
# Description: Compute addresses
.data
arr1: .word 5:20        
arr2: .half 7, -2, 8, -6 
arr3: .space 100
str1: .asciiz "This is a message"
str2: .asciiz "Another important string"

# Task 1
# Address: arr2 = 0x10010000 + (4 bytes * 20 words) = 0x10010050
#     	   arr3 = 0x10010050 + (2 bytes * 4 halfwords) = 0x10010058
#     	   str1 = 0x10010058 + 100 bytes = 0x100100BC
#     	   str2 = 0x100100BC + "This is a message"(18 bytes) = 0x100100CE

# Task 2
# Address: arr1[5] = 0x10010000 + (5 words * 4 bytes) = 0x10010014
#     	   arr1[17] = 0x10010000 + (17 words * 4 bytes) = 0x10010044

# Task 3
# following this formula: &arr3[i][j] = &arr3 + (i × 5 + j)
# Address: arr3[7][2] = 0x10010058 + (7 * 5 + 2) = 0x1001007D
#     	   arr3[11][4] = 0x10010058 + (11 * 5 + 4) = 0x10010093
#          arr3[19][3] = 0x10010058 + (19 * 5 + 3) = 0x100100BA

