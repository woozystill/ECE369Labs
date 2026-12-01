
# ECE369A - Lab 7
# VBSME on Pipelined MIPS Datapath
#
# Based on the Lab 3 VBSME implementation.
# Five test cases are executed sequentially.
#
# Expected results (row, column):
# Test 1: (12, 12)
# Test 2: (0, 4)
# Test 3: (3, 2)
# Test 4: (1, 1)
# Test 5: (16, 0)
#
# $v0 = row coordinate
# $v1 = column coordinate
#
# Data addresses begin at 0.
# Stack begins at byte address 16380.
# No pseudoinstructions or syscall instructions.

.data

# Test 1
asize1:
    .word 16, 16, 4, 4

frame1:
    .word 0, 1, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .word 1, 2, 3, 4, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15
    .word 2, 3, 32, 1, 2, 3, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30
    .word 3, 4, 1, 2, 3, 4, 18, 21, 24, 27, 30, 33, 36, 39, 42, 45
    .word 0, 4, 2, 3, 4, 5, 24, 28, 32, 36, 40, 44, 48, 52, 56, 60
    .word 0, 5, 3, 4, 5, 6, 30, 35, 40, 45, 50, 55, 60, 65, 70, 75
    .word 0, 6, 12, 18, 24, 30, 36, 42, 48, 54, 60, 66, 72, 78, 84, 90
    .word 0, 4, 14, 21, 28, 35, 42, 49, 56, 63, 70, 77, 84, 91, 98, 105
    .word 0, 8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120
    .word 0, 9, 18, 27, 36, 45, 54, 63, 72, 81, 90, 99, 108, 117, 126, 135
    .word 0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150
    .word 0, 11, 22, 33, 44, 55, 66, 77, 88, 99, 110, 121, 132, 143, 154, 165
    .word 0, 12, 24, 36, 48, 60, 72, 84, 96, 108, 120, 132, 0, 1, 2, 3
    .word 0, 13, 26, 39, 52, 65, 78, 91, 104, 114, 130, 143, 1, 2, 3, 4
    .word 0, 14, 28, 42, 56, 70, 84, 98, 112, 126, 140, 154, 2, 3, 4, 5
    .word 0, 15, 30, 45, 60, 75, 90, 105, 120, 135, 150, 165, 3, 4, 5, 6

window1:
    .word 0, 1, 2, 3, 1, 2, 3, 4, 2, 3, 4, 5, 3, 4, 5, 6


# Test 2
asize2:
    .word 16, 16, 4, 8

frame2:
    .word 7, 5, 8, 8, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0
    .word 7, 5, 8, 8, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0
    .word 7, 5, 8, 8, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0
    .word 7, 5, 8, 8, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0
    .word 0, 4, 2, 3, 4, 5, 24, 28, 32, 36, 40, 44, 48, 52, 56, 60
    .word 0, 5, 3, 4, 5, 6, 30, 35, 40, 45, 0, 0, 0, 0, 70, 75
    .word 0, 6, 12, 18, 24, 30, 36, 42, 48, 54, 0, 0, 0, 0, 84, 90
    .word 0, 4, 8, 8, 8, 8, 42, 49, 56, 63, 0, 0, 0, 0, 98, 105
    .word 0, 1, 8, 8, 8, 8, 48, 56, 64, 72, 0, 0, 0, 0, 112, 120
    .word 0, 1, 8, 8, 8, 8, 54, 63, 72, 81, 90, 99, 108, 117, 126, 135
    .word 0, 10, 8, 8, 8, 8, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150
    .word 0, 11, 22, 33, 44, 55, 66, 77, 88, 99, 110, 121, 132, 143, 154, 165
    .word 9, 9, 9, 9, 48, 60, 72, 84, 96, 108, 120, 132, 0, 1, 2, 3
    .word 9, 9, 9, 9, 52, 65, 78, 91, 104, 114, 130, 143, 1, 2, 3, 4
    .word 9, 9, 9, 9, 56, 70, 84, 98, 112, 126, 140, 154, 2, 3, 4, 5
    .word 9, 9, 9, 9, 60, 75, 90, 105, 120, 135, 150, 165, 3, 4, 5, 6

window2:
    .word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0


# Test 3
asize3:
    .word 16, 16, 8, 4

frame3:
    .word 7, 8, 8, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .word 7, 8, 8, 8, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15
    .word 7, 8, 8, 8, 2, 8, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30
    .word 7, 8, 8, 8, 8, 8, 18, 21, 24, 27, 30, 33, 36, 39, 42, 45
    .word 0, 4, 8, 8, 8, 8, 24, 28, 32, 36, 40, 44, 48, 52, 56, 60
    .word 0, 5, 8, 8, 8, 8, 30, 35, 40, 45, 50, 55, 60, 65, 70, 75
    .word 0, 6, 8, 8, 8, 8, 36, 42, 48, 54, 60, 66, 72, 78, 84, 90
    .word 0, 4, 8, 8, 8, 8, 42, 49, 56, 63, 70, 77, 84, 91, 98, 105
    .word 0, 1, 8, 8, 8, 8, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120
    .word 0, 1, 8, 8, 8, 8, 54, 63, 72, 81, 90, 99, 108, 117, 126, 135
    .word 0, 10, 8, 8, 8, 8, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150
    .word 0, 11, 22, 33, 44, 55, 66, 77, 88, 99, 110, 121, 132, 143, 154, 165
    .word 9, 9, 9, 9, 48, 60, 72, 84, 96, 108, 120, 132, 0, 1, 2, 3
    .word 9, 9, 9, 9, 52, 65, 78, 91, 104, 114, 130, 143, 1, 2, 3, 4
    .word 9, 9, 9, 9, 56, 70, 84, 98, 112, 126, 140, 154, 2, 3, 4, 5
    .word 9, 9, 9, 9, 60, 75, 90, 105, 120, 135, 150, 165, 3, 4, 5, 6

window3:
    .word 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
    .word 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8


# Test 4
asize4:
    .word 16, 16, 4, 4

frame4:
    .word 9, 9, 9, 9, 0, 0, 0, 0, 0, 0, 0, 0, 6, 7, 7, 7
    .word 9, 7, 7, 7, 7, 5, 6, 7, 8, 9, 10, 11, 6, 7, 7, 7
    .word 9, 7, 7, 7, 7, 3, 12, 14, 16, 18, 20, 6, 6, 7, 7, 7
    .word 9, 7, 7, 7, 7, 4, 18, 21, 24, 27, 30, 33, 6, 7, 7, 7
    .word 0, 7, 7, 7, 7, 5, 24, 28, 32, 36, 40, 44, 48, 52, 56, 60
    .word 0, 5, 3, 4, 5, 6, 30, 35, 40, 45, 50, 55, 60, 65, 70, 75
    .word 0, 6, 12, 18, 24, 30, 36, 42, 48, 54, 60, 66, 72, 78, 84, 90
    .word 0, 4, 14, 21, 28, 35, 42, 49, 56, 63, 70, 77, 84, 91, 98, 105
    .word 0, 8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120
    .word 0, 9, 18, 27, 36, 45, 54, 63, 72, 81, 90, 99, 108, 117, 126, 135
    .word 0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150
    .word 0, 11, 22, 33, 44, 55, 66, 77, 88, 99, 110, 121, 132, 143, 154, 165
    .word 9, 9, 9, 9, 48, 60, 72, 84, 96, 108, 120, 132, 0, 1, 2, 3
    .word 9, 9, 9, 9, 52, 65, 78, 91, 104, 114, 130, 143, 1, 2, 3, 4
    .word 9, 9, 9, 9, 56, 70, 84, 98, 112, 126, 140, 154, 2, 3, 4, 5
    .word 9, 9, 9, 9, 60, 75, 90, 105, 120, 135, 150, 165, 3, 4, 5, 6

window4:
    .word 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7


# Test 5
asize5:
    .word 32, 32, 8, 16

frame5:
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8
    .word 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 2, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8

window5:
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1


.text
.globl main

main:
    # Initialize stack pointer to last aligned word
    addi $sp, $zero, 16380

    # Test 1: expected (12, 12)
    addi $a0, $zero, 0
    addi $a1, $zero, 16
    addi $a2, $zero, 1040
    jal vbsme

    # Test 2: expected (0, 4)
    addi $a0, $zero, 1104
    addi $a1, $zero, 1120
    addi $a2, $zero, 2144
    jal vbsme

    # Test 3: expected (3, 2)
    addi $a0, $zero, 2272
    addi $a1, $zero, 2288
    addi $a2, $zero, 3312
    jal vbsme

    # Test 4: expected (1, 1)
    addi $a0, $zero, 3440
    addi $a1, $zero, 3456
    addi $a2, $zero, 4480
    jal vbsme

    # Test 5: expected (16, 0)
    addi $a0, $zero, 4544
    addi $a1, $zero, 4560
    addi $a2, $zero, 8656
    jal vbsme

end_program:
    j end_program


# VBSME - circular search implementation
vbsme:
    # Save registers
    addi $sp, $sp, -36
    sw $ra, 32($sp)
    sw $s0, 28($sp)
    sw $s1, 24($sp)
    sw $s2, 20($sp)
    sw $s3, 16($sp)
    sw $s4, 12($sp)
    sw $s5, 8($sp)
    sw $s6, 4($sp)
    sw $s7, 0($sp)

    # Load dimensions
    lw $t0, 0($a0)
    lw $s1, 4($a0)
    lw $s2, 8($a0)
    lw $s3, 12($a0)

    # Initialize search boundaries
    sub $s5, $t0, $s2
    sub $s7, $s1, $s3
    add $s4, $zero, $zero
    add $s6, $zero, $zero

    # Maximum positive signed integer for initial SAD
    addi $s0, $zero, -1
    srl $s0, $s0, 1

    # Initialize best coordinates
    add $v0, $zero, $zero
    add $v1, $zero, $zero

search_check:
    slt $t0, $s5, $s4
    bne $t0, $zero, done
    slt $t0, $s7, $s6
    bne $t0, $zero, done

    add $t8, $s4, $zero
    add $t9, $s6, $zero

search_top:
    slt $t0, $s7, $t9
    bne $t0, $zero, search_top_done

    jal convert_position

    slt $t0, $t7, $s0
    beq $t0, $zero, search_top_next
    add $s0, $t7, $zero
    add $v0, $t8, $zero
    add $v1, $t9, $zero

search_top_next:
    addi $t9, $t9, 1
    j search_top

search_top_done:
    addi $s4, $s4, 1
    add $t8, $s4, $zero
    add $t9, $s7, $zero

search_right:
    slt $t0, $s5, $t8
    bne $t0, $zero, search_right_done

    jal convert_position

    slt $t0, $t7, $s0
    beq $t0, $zero, search_right_next
    add $s0, $t7, $zero
    add $v0, $t8, $zero
    add $v1, $t9, $zero

search_right_next:
    addi $t8, $t8, 1
    j search_right

search_right_done:
    addi $s7, $s7, -1
    slt $t0, $s5, $s4
    bne $t0, $zero, search_skip_bottom
    add $t8, $s5, $zero
    add $t9, $s7, $zero

search_bottom:
    slt $t0, $t9, $s6
    bne $t0, $zero, search_bottom_done

    jal convert_position

    slt $t0, $t7, $s0
    beq $t0, $zero, search_bottom_next
    add $s0, $t7, $zero
    add $v0, $t8, $zero
    add $v1, $t9, $zero

search_bottom_next:
    addi $t9, $t9, -1
    j search_bottom

search_bottom_done:
    addi $s5, $s5, -1

search_skip_bottom:
    slt $t0, $s7, $s6
    bne $t0, $zero, search_skip_left
    add $t8, $s5, $zero
    add $t9, $s6, $zero

search_left:
    slt $t0, $t8, $s4
    bne $t0, $zero, search_left_done

    jal convert_position

    slt $t0, $t7, $s0
    beq $t0, $zero, search_left_next
    add $s0, $t7, $zero
    add $v0, $t8, $zero
    add $v1, $t9, $zero

search_left_next:
    addi $t8, $t8, -1
    j search_left

search_left_done:
    addi $s6, $s6, 1

search_skip_left:
    j search_check


done:
    # Restore saved registers
    lw $s7, 0($sp)
    lw $s6, 4($sp)
    lw $s5, 8($sp)
    lw $s4, 12($sp)
    lw $s3, 16($sp)
    lw $s2, 20($sp)
    lw $s1, 24($sp)
    lw $s0, 28($sp)
    lw $ra, 32($sp)

    addi $sp, $sp, 36
    jr $ra


# Calculate the address for the current search position
convert_position:
    add $t0, $zero, $zero
    add $t1, $zero, $zero

sad_row_offset:
    beq $t1, $t8, sad_row_offset_done
    add $t0, $t0, $s1
    addi $t1, $t1, 1
    j sad_row_offset

sad_row_offset_done:
    add $t0, $t0, $t9
    sll $t0, $t0, 2
    add $t0, $a1, $t0

    # Save registers before SAD calculation
    addi $sp, $sp, -36
    sw $ra, 32($sp)
    sw $a1, 28($sp)
    sw $s0, 24($sp)
    sw $s4, 20($sp)
    sw $s5, 16($sp)
    sw $v0, 12($sp)
    sw $v1, 8($sp)
    sw $t8, 4($sp)
    sw $t9, 0($sp)

    add $a1, $t0, $zero
    jal task1_sad

    add $t7, $s5, $zero

    # Restore registers
    lw $t9, 0($sp)
    lw $t8, 4($sp)
    lw $v1, 8($sp)
    lw $v0, 12($sp)
    lw $s5, 16($sp)
    lw $s4, 20($sp)
    lw $s0, 24($sp)
    lw $a1, 28($sp)
    lw $ra, 32($sp)

    addi $sp, $sp, 36
    jr $ra


# Sum of Absolute Differences
task1_sad:
    # Load dimensions
    lw $s0, 0($a0)
    lw $s1, 4($a0)
    lw $s2, 8($a0)
    lw $s3, 12($a0)

    add $s4, $a1, $zero

    # SAD total and row counter
    addi $t0, $zero, 0
    addi $t1, $zero, 0

sad_row_loop:
    beq $t1, $s2, sad_done
    addi $t2, $zero, 0

sad_col_loop:
    beq $t2, $s3, sad_next_row

    # Window address
    mul $t3, $t1, $s3
    add $t3, $t3, $t2
    sll $t3, $t3, 2
    add $t4, $a2, $t3
    lw $t5, 0($t4)

    # Frame address
    mul $t6, $t1, $s1
    add $t6, $t6, $t2
    sll $t6, $t6, 2
    add $t7, $s4, $t6
    lw $t8, 0($t7)

    # Absolute difference
    sub $t9, $t8, $t5
    bgez $t9, sad_add
    sub $t9, $zero, $t9

sad_add:
    add $t0, $t0, $t9
    addi $t2, $t2, 1
    j sad_col_loop

sad_next_row:
    addi $t1, $t1, 1
    j sad_row_loop

sad_done:
    add $s5, $t0, $zero
    jr $ra
