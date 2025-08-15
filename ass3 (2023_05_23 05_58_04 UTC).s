
		.data
upperbound: 	.word 0
specialnumber: 	.word 0
printvar: 	.word 1
prompt1: 	.asciiz "Upper bound: "
prompt2: 	.asciiz "Special number: "
exclamation:	.asciiz "!"
		.text
		.globl main
main:
	li $v0, 4
	la $a0, prompt1
	syscall
	
	li $v0, 5
	syscall
	sw $v0, upperbound
	
	li $v0, 4
	la $a0, prompt2
	syscall
	li $v0, 5
	syscall
	sw $v0, specialnumber
	b begin
begin:
	lw $t1, upperbound
	lw $t0, printvar
	bgt $t0, $t1, end
	
	move $a0, $t0
	li $v0, 1
	syscall
	
	lw $t0, printvar
	
	lw $t3, specialnumber
	beq $t0, $t3, iftrue
	addi $t0, $t0, 1
	sw $t0, printvar
	b begin
iftrue:
	la $a0, exclamation
	li $v0, 4
	syscall
	lw $t0, printvar
	addi $t0, $t0, 1
	sw $t0, printvar
	b begin
end:
	jr $ra
