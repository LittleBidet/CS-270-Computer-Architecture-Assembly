	.data
var: 	.word
	.text
	.globl main
main:
	li $v0, 5
	syscall
	sw $v0, var
	move $a0, $v0
	li $v0, 1
	syscall
	
	lw $t0, var
	lw $a0, var
	add $a0, $a0, $t0
	add $a0, $a0, $t0
	li $v0, 1
	syscall
	
	lw $a0, var
	sra $a0, $a0, 1
	li $v0, 1
	syscall
	jr $ra