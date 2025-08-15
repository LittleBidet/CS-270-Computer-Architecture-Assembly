                .data
my_string:      .space 40
prompt:		.asciiz "Enter a string: "
                .text
                .globl main
main:
	subi $sp, $sp, 32
	sw $ra, 28($sp)
	
	la $a0, prompt
	la $a1, my_string
	li $a2, 40
	jal InputConsoleString
	
	la $a0, my_string
	jal PrintString
	
	lw $ra, 28($sp)
	addi $sp, $sp, 32
	jr $ra
	
.include "./util.s"