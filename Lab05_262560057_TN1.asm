# Name: <Ho ten>   Student ID: 262560057
# Purpose: Lab 05 TN1 - add a bonus to one score of class A and check pass/fail
# D = 7, M = 55 + 4*7 = 83, K = 4*7 = 28
.data
classA: .word 72, 55, 90, 48, 63, 85, 39, 77, 60, 94
mFail:  .asciiz "failed\n"
mPass:  .asciiz "passed\n"
.text
.globl main
main:
la   $s0, classA        # $s0 = address of class A
addi $s1, $zero, 5      # $s1 = bonus
addi $s2, $zero, 83     # $s2 = pass mark M = 83
lw   $t1, 28($s0)       # old score, offset K = 28
add  $t2, $t1, $s1      # new score = old score + bonus
sw   $t2, 28($s0)       # store it back, offset K = 28
slt  $t3, $t2, $s2      # $t3 = 1 if new score < M
beq  $t3, $zero, passed
la   $a0, mFail
j    print
passed:
la   $a0, mPass
print:
li   $v0, 4
syscall
li   $v0, 10
syscall
