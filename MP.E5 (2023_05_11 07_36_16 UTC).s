                .data
my_string:         .asciiz "hello"
                .text
                .globl main
main:
	subi $sp, $sp, 32
	sw $ra, 28($sp)
	la $a0, my_string
	jal replace_start_with_z
	move $a0, $v0
	jal PrintString
	
	lw $ra, 28($sp)
	addi $sp, $sp, 32
	jr $ra
	
replace_start_with_z:
	subi $sp, $sp, 32
	sw $ra, 28($sp)
	sw $a0, 24($sp)
	jal strlen
	lw $a0, 24($sp)
	ble $v0, $zero, Lend
	
	li $t0, 'Z'
	sb $t0, ($a0)
  Lend:
  	move $v0, $a0
	lw $ra, 28($sp)
	addi $sp, $sp, 32
	jr $ra
	
.include "./util.s"
