    .data
min:       .word 1
max:       .word 10
num:       .word 8     # I'd recommend trying different values
                       # for this variable when testing.
msgintro:  .asciiz "Guess must be a hexadecimal number between "
msgand:    .asciiz " and "
msgend:    .asciiz "\nEnter your guess (or nothing to quit).\n"
msgnl:     .asciiz "\n"
msgwin:    .asciiz "Got it!"
msghigh:   .asciiz "Guess is too high."
msglow:    .asciiz "Guess is too low."
    .text
    .globl main
main:
    ##################
    # YOUR CODE HERE #
    ##################

    # Step 1: Build prompt.
   

    # Step 2: Repeatedly use GetGuess to get a guess
    # from the user and report if it is too high, too
    # low, or correct.


################################
# GetGuess
################################
    .data
invalid:    .asciiz "Not a valid hexadecimal number"
badrange:   .asciiz "Guess not in range"
    .text
    .globl  GetGuess
# 
# int GetGuess(char * question, int min, int max)
# -----
# This is your function from assignment 5. It repeatedly
# asks the user for a guess until the guess is a valid
# hexadecimal number between min and max.
GetGuess:
    
    ###################################
    # YOUR CODE FROM ASMT 5 HERE      #
    ###################################    
	subi $sp, $sp, 40
	sw $ra, 36($sp)
	
	sw $a0, 44($sp)
	sw $a1, 48($sp)
	sw $a2, 52($sp)
loopbegin:
	lw $a0, 44($sp)
	la $a1, 16($sp)
	li $a2, 16
	jal InputConsoleString
	beq $v0, $zero, firstif
	
	la $a0, 32($sp)
	la $a1, 16($sp)
	jal axtoi
	
	li $t0, 1
	bne $v0, $t0, secondif
	
	lw $t0, 32($sp)
	lw $t1, 48($sp)
	slt $t3, $t0, $t1
	lw $t1, 52($sp)
	sgt $t4, $t0 $t1
	or $t4, $t4, $t3
	bne $t4, $zero, thirdif
	b return
firstif:
	li $v0, -1
	b Lend
	
secondif:
	la $a0, invalid
	jal PrintString
	b loopbegin
	
thirdif:
	la $a0, badrange
	jal PrintString
	b loopbegin
	
return:
	lw $v0, 32($sp)
	
Lend:    	
	lw $ra, 36($sp)
	addi $sp, $sp, 40
	jr      $ra

###################################
#     OTHER HELPER FUNCTIONS      #
###################################

#
# char * strdup2 (char * str1, char * str2)
# -----
# strdup2 takes two strings, allocates new space big enough to hold 
# of them concatenated (str1 followed by str2), then copies each 
# string to the new space and returns a pointer to the result.
#
# strdup2 assumes neither str1 no str2 is NULL AND that malloc
# returns a valid pointer.
    .globl  strdup2
strdup2:
    # $ra   at 28($sp)
    # len1  at 24($sp)
    # len2  at 20($sp)
    # new   at 16($sp)
    sub     $sp,$sp,32
    sw      $ra,28($sp)
    
    # save $a0,$a1
    # str1  at 32($sp)
    # str2  at 36($sp)
    sw      $a0,32($sp)
    sw      $a1,36($sp)
    
    # get the lengths of each string 
    jal     strlen
    sw      $v0,24($sp)

    lw      $a0,36($sp)
    jal     strlen
    sw      $v0,20($sp)

    # allocate space for the new concatenated string 
    add     $a0,$v0,1
    lw      $t0,24($sp)
    add     $a0,$a0,$t0
    jal     malloc
    
    sw      $v0,16($sp)

    # copy each to the new area 
    move    $a0,$v0
    lw      $a1,32($sp)
    jal     strcpy

    lw      $a0,16($sp)
    lw      $t0,24($sp)
    add     $a0,$a0,$t0
    lw      $a1,36($sp)
    jal     strcpy

    # return the new string
    lw      $v0,16($sp)
    lw      $ra,28($sp)
    add     $sp,$sp,32
    jr      $ra

    .include  "./util.s"
