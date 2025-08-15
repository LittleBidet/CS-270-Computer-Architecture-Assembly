        .data
x:      .word 7
y:	.word 5
prompt:	.asciiz "Enter number: "
        .text
        .globl main
main:
        # Write your code here...
        li $v0, 4
        la $a0, prompt
        syscall
        
        li $v0, 5
        syscall
        sw $v0, x
        
        li $v0, 4
        la $a0, prompt
        syscall
        
        li $v0, 5
        syscall
        sw $v0, y
        
        
	lw $t0, x
	lw $t1, y
	add $a0, $t1, $t0
	li $v0, 1
	syscall
	
        jr $ra