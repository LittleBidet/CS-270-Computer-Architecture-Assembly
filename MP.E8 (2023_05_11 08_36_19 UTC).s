                .data
my_string:      .space 40
prompt:		.asciiz "Enter a hexadecimal number: "
error:		.asciiz "Invalid hexadecimal number.\n"
                .text
                .globl main
main:
	subi $sp, $sp, 32
	sw $ra, 28($sp)
Lloop_begin:
	la $a0, prompt
	la $a1, my_string
	li $a2, 40
	jal InputConsoleString
	
	la $a0, 24($sp)
	la $a1, my_string
	jal axtoi
	beq $v0, $zero, Lif_begin
	b Lelse
Lif_begin:
	la $a0, error
	jal PrintString
	b Lloop_begin
Lelse:
	lw $a0, 24($sp)
	jal PrintInteger
Lloop_end:
	lw $ra, 28($sp)
	addi $sp, $sp, 32
	jr $ra
	
.include "./util.s"