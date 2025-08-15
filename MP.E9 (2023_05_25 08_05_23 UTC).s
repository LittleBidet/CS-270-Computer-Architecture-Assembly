                .data
prompt:		.asciiz "Enter a string: "
prefix:		.asciiz "You typed: "
                .text
                .globl main
main:
	subi $sp, $sp, 40
	sw $ra, 36($sp)
        addi    $a0, $sp, 16
        li      $a1, 40
        jal     generate_echo_string
        lw $ra, 36($sp)
        addi $sp, $sp, 40
	jr $ra
	
generate_echo_string:
	subi $sp, $sp, 40
	sw $ra, 36($sp)
	sw $s0, 16($sp)
	sw $a1, 32($sp) #saves the max_bytes
	move $s0, $a0
	
	li $t0, 0
	addi $a1, $a1, -1
	add $t1, $s0, $a1
	sb $t0, ($t1)
	
	la $a0, prefix
	jal strlen
	sw $v0, 28($sp) #saves the prefix length
	
	la $a0, 16($sp)
	la $a1, prefix
	lw $a2, 32($sp)
	subi $a2, $a2, 1
	jal strncpy
	
	lw $t0, 28($sp)
	lw $t1, 32($sp)
	bge $t0, $t1, Lif_begin
	
	la $a0, prompt
	la $t3, 16($sp)
	add $a1, $t3, $t0
	lw $t0, 32($sp)
	lw $t1, 28($sp)
	sub $a2, $t0, $t1
	jal InputConsoleString
Lif_begin:
	lw $s0, 16($sp)
	lw $ra, 36($sp)
	addi $sp, $sp, 40
	jr $ra
.include "./util.s"
