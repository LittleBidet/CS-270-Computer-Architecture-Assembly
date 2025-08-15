                .data
my_string:      .space 40
prompt:		.asciiz "Enter a string: "
prefix:		.asciiz "You typed: "
                .text
                .globl main
main:
	subi $sp, $sp, 32
	sw $ra, 28($sp)
	li $v0, 4
	la $a0, prompt
	syscall
	
	li $v0, 5
	syscall
	sw $a0, ($v0)
	jal generate_echo_string
	lw $ra, 28($sp)
	addi $sp, $sp, 32
	jr $ra
	
generate_echo_string:
	subi $sp, $sp, 32
	sw $ra, 28($sp)
	
	li $t0, '\0'
	sw $a1, 20($sp) #saves the max_bytes
	subi $t2, $a1, 1
	add $t1, $a0, $t2
	sb $t0, ($t1)
	sw $t1, 16($sp) #saves the new string_to_modify
	
	la $a0, prefix
	jal strlen
	sw $v0, 24($sp) #saves the prefix length
	
	lw $a0, 24($sp)
	la $a1, prefix
	lw $a2, 20($sp)
	subi $a2, $a2, 1
	jal strncpy
	
	lw $t0, 24($sp)
	lw $t1, 20($sp)
	bge $t0, $t1, Lif_begin
	
	lw $t3, 24($sp)
	add $a1, $t3, $t0
	move $a2, $t1
	la $a0, prompt
	sub $a3, $t1, $t0
	jal InputConsoleString
Lif_begin:
	lw $ra, 28($sp)
	addi $sp, $sp, 32
	jr $ra
.include "./util.s"
