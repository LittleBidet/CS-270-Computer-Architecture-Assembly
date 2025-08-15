	.data
array:		.word 10, 0, 10, 10, 50, 75, 0, 0, 0
array_size: 	.word 9
	.text
	.globl main
main:
	la $t0, array
	li $t1, 0
	li $t2, 0
	lw $t3, array_size
loopbegin:
	beq $t1, $t3, loopend
	lw $t4, ($t0)
	beq $zero, $t4, iffound
	addi $t0, $t0, 4
	addi $t1, $t1, 1
	b loopbegin
iffound:
	addi $t2, $t2, 1
	addi $t0, $t0, 4
	addi $t1, $t1, 1
	b loopbegin
loopend:
	li $v0, 1
	move $a0, $t2
	syscall
	jr $ra