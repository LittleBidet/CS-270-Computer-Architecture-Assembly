	.data
sentence:	.asciiz "I want to find something! to eat !!!!"
	.text
	.globl main
main:
	la $t0, sentence
	li $t1, 0 #loop var
	li $t2, 0 #count
	li $t3, '!'
loopbegin:
	lb $t4, ($t0)
	beq $t4, $zero, loopend
	beq $t3, $t4, iffound
	addi $t0, $t0, 1
	addi $t1, $t1, 1
	b loopbegin
iffound:
	addi $t2, $t2, 1
	addi $t0, $t0, 1
	addi $t1, $t1, 1
	b loopbegin
loopend:
	li $v0, 1
	move $a0, $t2
	syscall
	jr $ra