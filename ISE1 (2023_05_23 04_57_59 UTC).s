
	.data
prompt: .asciiz "Enter percentage: "
A:	.asciiz "A"
B:	.asciiz "B"
C:	.asciiz "C"
D:	.asciiz "D"
F:	.asciiz "F"
zero: .asciiz "zero"
	.text
	.globl main
main:
	li $v0, 4
	la $a0, prompt
	syscall
	
	li $v0, 5
	syscall
	
	li $t0,90
	bge $v0, $t0, LA
	
	li $t0,80
	bge $v0, $t0, LB
	
	li $t0,70
	bge $v0, $t0, LC
	
	li $t0, 60
	bge $v0, $t0, LD
	
	b LF
LA:
	li $v0, 4
	la $a0, A
	syscall
	b Lend
LB:
	li $v0, 4
	la $a0, B
	syscall
	b Lend
LC:
	li $v0, 4
	la $a0, C
	syscall
	b Lend
LD:
	li $v0, 4
	la $a0, D
	syscall
	b Lend
LF:
	li $v0, 4
	la $a0, F
	syscall
Lend:
	jr $ra