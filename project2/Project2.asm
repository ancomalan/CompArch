	# ECE/CS 4613 - Project 2. Name: Alan Vo
	# MARS: delayed branching OFF; pseudo-instructions ON.
.data
        .align  4                                                               # Align array to a 16-byte cache block.
array:  .word   1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
        .word   17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32
        .word   33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48
        .word   49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64
.text
        .globl  main
main:
	la      $a0,            array
	addi    $a1,            $zero,  16                                             # Elements in each sequence; keep at 16.
	addi    $a2,            $zero,  1                                              # Index increase: 1 or 4.
	addi    $a3,            $zero,  1                                              # Read the sequence once or twice: 1 or 2.
	move    $v0,            $zero                                                  # total sum
	move    $v1,            $zero
	move    $t0,            $zero                                                  # Completed repetitions.
	sll     $t1,            $a2,    2                                              # TODO: replace to set $t1 = 4 * $a2. (byte offset the index)
repeat_loop:
	beq     $t0,            $a3,    done
	move    $t2,            $a0                                                    # Restart at array[0].
	move    $t3,            $zero
element_loop:
	lw      $t4,            0($t2)
	addu    $v0,            $v0,    $t4
	addiu   $v1,            $v1,    1                                              # increment array-load count
	addu    $t2,            $t2,    $t1                                            # update array index (add to base address)
	addiu   $t3,            $t3,    1
	bne     $t3,            $a1,    element_loop                                   # loop through all 16 elements
	addiu   $t0,            $t0,    1                                              # increment completed repetitions
	j       repeat_loop
done:
	move    $s3,            $v0                                                    # Total sum.
	move    $s5,            $v1                                                    # Total array-load count.
	addi    $v0,            $zero,  10
	syscall