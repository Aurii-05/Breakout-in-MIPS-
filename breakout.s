########################################################################
# Breakout!
########################################################################

#![tabsize(8)]

# ##########################################################
# ####################### Constants ########################
# ##########################################################

# C constants
FALSE = 0
TRUE  = 1

MAX_GRID_WIDTH = 60
MIN_GRID_WIDTH = 6
GRID_HEIGHT    = 12

BRICK_ROW_START = 2
BRICK_ROW_END   = 7
BRICK_WIDTH     = 3
PADDLE_WIDTH    = 6
PADDLE_ROW      = GRID_HEIGHT - 1

BALL_FRACTION  = 24
BALL_SIM_STEPS = 3
MAX_BALLS      = 3
BALL_NONE      = 'X'
BALL_NORMAL    = 'N'
BALL_SUPER     = 'S'

VERTICAL       = 0
HORIZONTAL     = 1

MAX_SCREEN_UPDATES = 24

KEY_LEFT        = 'a'
KEY_RIGHT       = 'd'
KEY_SUPER_LEFT  = 'A'
KEY_SUPER_RIGHT = 'D'
KEY_STEP        = '.'
KEY_BIG_STEP    = ';'
KEY_SMALL_STEP  = ','
KEY_DEBUG_INFO  = '?'
KEY_SCREEN_UPD  = 's'
KEY_HELP        = 'h'

# NULL is defined in <stdlib.h>
NULL  = 0

# Other useful constants
SIZEOF_CHAR = 1
SIZEOF_INT  = 4

BALL_X_OFFSET      = 0
BALL_Y_OFFSET      = 4
BALL_X_FRAC_OFFSET = 8
BALL_Y_FRAC_OFFSET = 12
BALL_DX_OFFSET     = 16
BALL_DY_OFFSET     = 20
BALL_STATE_OFFSET  = 24
# <implicit 3 bytes of padding>
SIZEOF_BALL = 28

SCREEN_UPDATE_X_OFFSET = 0
SCREEN_UPDATE_Y_OFFSET = 4
SIZEOF_SCREEN_UPDATE   = 8

MANY_BALL_CHAR = '#'
ONE_BALL_CHAR  = '*'
PADDLE_CHAR    = '-'
EMPTY_CHAR     = ' '
GRID_TOP_CHAR  = '='
GRID_SIDE_CHAR = '|'

	.data
# ##########################################################
# #################### Global variables ####################
# ##########################################################

# !!! DO NOT ADD, REMOVE, OR MODIFY ANY OF THESE DEFINITIONS !!!

grid_width:			# int grid_width;
	.word	0

balls:				# struct ball balls[MAX_BALLS];
	.byte	0:MAX_BALLS*SIZEOF_BALL

bricks:				# char bricks[GRID_HEIGHT][MAX_GRID_WIDTH];
	.byte	0:GRID_HEIGHT*MAX_GRID_WIDTH

bricks_destroyed:		# int bricks_destroyed;
	.word	0

total_bricks:			# int total_bricks;
	.word	0

paddle_x:			# int paddle_x;
	.word	0

score:				# int score;
	.word	0

combo_bonus:			# int combo_bonus;
	.word	0

screen_updates:			# struct screen_update screen_updates[MAX_SCREEN_UPDATES];
	.byte	0:MAX_SCREEN_UPDATES*SIZEOF_SCREEN_UPDATE

num_screen_updates:		# int num_screen_updates;
	.word	0

whole_screen_update_needed:	# int whole_screen_update_needed;
	.word	0

no_auto_print:			# int no_auto_print;
	.word	0


# ##########################################################
# ######################### Strings ########################
# ##########################################################

# !!! DO NOT ADD, REMOVE, OR MODIFY ANY OF THESE STRINGS !!!

str_print_welcome_1:
	.asciiz	"Welcome to 1521 breakout! In this game you control a "
str_print_welcome_2:
	.asciiz	"paddle (---) with\nthe "
str_print_welcome_3:	# note: this string is used twice
	.asciiz	" and "
str_print_welcome_4:
	.asciiz	" (or "
str_print_welcome_5:
	.asciiz	" for fast "
str_print_welcome_6:
	.asciiz	"movement) keys, and your goal is\nto bounce the ball ("
str_print_welcome_7:
	.asciiz	") off of the bricks (digits). Every ten "
str_print_welcome_8:
	.asciiz	"bricks\ndestroyed spawns an extra ball. The "
str_print_welcome_9:
	.asciiz	" key will advance time one step.\n\n"

str_read_grid_width_prompt:
	.asciiz	"Enter the width of the playing field: "
str_read_grid_width_out_of_bounds_1:
	.asciiz	"Bad input, the width must be between "
str_read_grid_width_out_of_bounds_2:
	.asciiz	" and "
str_read_grid_width_not_multiple:
	.asciiz	"Bad input, the grid width must be a multiple of "

str_game_loop_win:
	.asciiz	"\nYou win! Congratulations!\n"
str_game_loop_game_over:
	.asciiz	"Game over :(\n"
str_game_loop_final_score:
	.asciiz	"Final score: "

str_print_game_score:
	.asciiz	" SCORE: "

str_hit_brick_bonus_ball:
	.asciiz	"\n!! Bonus ball !!\n"

str_run_command_prompt:
	.asciiz	" >> "
str_run_command_bad_cmd_1:
	.asciiz	"Bad command: '"
str_run_command_bad_cmd_2:
	.asciiz	"'. Run `h` for help.\n"

str_print_debug_info_1:
	.asciiz	"      grid_width = "
str_print_debug_info_2:
	.asciiz	"        paddle_x = "
str_print_debug_info_3:
	.asciiz	"bricks_destroyed = "
str_print_debug_info_4:
	.asciiz	"    total_bricks = "
str_print_debug_info_5:
	.asciiz	"           score = "
str_print_debug_info_6:
	.asciiz	"     combo_bonus = "
str_print_debug_info_7:
	.asciiz	"        num_screen_updates = "
str_print_debug_info_8:
	.asciiz	"whole_screen_update_needed = "
str_print_debug_info_9:
	.asciiz	"ball["
str_print_debug_info_10:
	.asciiz	"  y: "
str_print_debug_info_11:
	.asciiz	", x: "
str_print_debug_info_12:
	.asciiz	"  x_fraction: "
str_print_debug_info_13:
	.asciiz	"  y_fraction: "
str_print_debug_info_14:
	.asciiz	"  dy: "
str_print_debug_info_15:
	.asciiz	", dx: "
str_print_debug_info_16:
	.asciiz	"  state: "
str_print_debug_info_17:
	.asciiz	" ("
str_print_debug_info_18:
	.asciiz	")\n"
str_print_debug_info_19:
	.asciiz	"\nbricks["
str_print_debug_info_20:
	.asciiz	"]: "
str_print_debug_info_21:
	.asciiz	"]:\n"

# !!! Reminder to not not add to or modify any of the above !!!
# !!! strings or any other part of the data segment.        !!!
# !!! If you add more strings you will likely break the     !!!
# !!! autotests and automarking.                            !!!


############################################################
####                                                    ####
####   Your journey begins here, intrepid adventurer!   ####
####                                                    ####
############################################################

################################################################################
#
# Implement the following functions,
# and check these boxes as you finish implementing each function.
#
#  SUBSET 0
#  - [ ] print_welcome
#  - [ ] main
#  SUBSET 1
#  - [ ] read_grid_width
#  - [ ] game_loop
#  - [ ] initialise_game
#  - [ ] move_paddle
#  - [ ] count_total_active_balls
#  - [ ] print_cell
#  SUBSET 2
#  - [ ] register_screen_update
#  - [ ] count_balls_at_coordinate
#  - [ ] print_game
#  - [ ] spawn_new_ball
#  - [ ] move_balls
#  SUBSET 3
#  - [ ] move_ball_in_axis
#  - [ ] hit_brick
#  - [ ] check_ball_paddle_collision
#  - [ ] move_ball_one_cell
#  PROVIDED
#  - [X] print_debug_info
#  - [X] run_command
#  - [X] print_screen_updates


################################################################################
# .TEXT <print_welcome>
        .text
print_welcome:
	# Subset:   0
	#
	# Frame:    []
	# Uses:     [$v0, $a0]
	# Clobbers: [$v0, $a0]
	#
	# Locals:
	#   - None
	#
	# Structure:
	#   print_welcome
	#   -> [prologue]
	#       -> body
	#   -> [epilogue]

print_welcome__prologue:
	begin
print_welcome__body:
	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_1	# "Welcome to 1521 breakout! In this game you control a "	
	syscall					# printf("Welcome to 1521 breakout! In this game you control a ")

	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_2	# "paddle (---) with\nthe "	
	syscall					# printf("paddle (---) with\nthe ")

	li	$v0, 11				# sycall 11: print_character
	la	$a0, KEY_LEFT			# "%c"
	syscall					# printf("%c", KEY_LEFT);

	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_3	# " and "
	syscall					# printf(" and ");

	li	$v0, 11				# sycall 11: print_character
	la	$a0, KEY_RIGHT			# "%c"
	syscall					# printf("%c", KEY_RIGHT);

	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_4	# " (or "
	syscall					# printf(" (or ");
	
	li	$v0, 11				# sycall 11: print_character
	la	$a0, KEY_SUPER_LEFT		# "%c"
	syscall					# printf("%c", KEY_SUPER_LEFT);

	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_3	# " and "
	syscall					# printf(" and ");

	li	$v0, 11				# syscall 11: print_character
	la	$a0, KEY_SUPER_RIGHT		# "%c"
	syscall					# printf("%c", KEY_SUPER_RIGHT);

	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_5	# " for fast "
	syscall					# printf(" for fast ");

	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_6	# "movement) keys, and your goal is\nto bounce the ball ("
	syscall					# printf("movement) keys, and your goal is\nto bounce the ball (");

	li	$v0, 11				# syscall 11: print_character
	la	$a0, ONE_BALL_CHAR		# "%c"
	syscall					# printf("%c", ONE_BALL_CHAR);

	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_7	# ") off of the bricks (digits). Every ten "
	syscall					# printf(") off of the bricks (digits). Every ten ");

	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_8	# "bricks\ndestroyed spawns an extra ball. The "
	syscall					# printf("bricks\ndestroyed spawns an extra ball. The ");

	li	$v0, 11				# syscall 11: print_character
	la	$a0, KEY_STEP			# "%c"
	syscall					# printf("%c", KEY_STEP);

	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_welcome_9	# " key will advance time one step.\n\n"
	syscall					# printf(" key will advance time one step.\n\n");

print_welcome__epilogue:
	end
	jr      $ra



################################################################################
# .TEXT <main>
        .text
main:
	# Subset:   0
	#
	# Frame:    [$ra]  
	# Uses:     [$v0]
	# Clobbers: [$v0]
	#
	# Locals:
	#   - None
	#
	# Structure:
	#   main
	#   -> [prologue]
	#       -> body
	#   -> [epilogue]

main__prologue:
	begin
	push	$ra

main__body:
	jal	print_welcome			# print_welcome();print_welcome();

	jal	read_grid_width			# read_grid_width();

	jal	initialise_game			# initialise_game();

	jal	game_loop			# game_loop();

main__epilogue:
	pop	$ra
	end
	li	$v0, 0
	jr	$ra				# return 0


################################################################################
# .TEXT <read_grid_width>
        .text
read_grid_width:
	# Subset:   1
	#
	# Frame:    [$s0, $s1, $s2]   
	# Uses:     [$a0, $v0, $s0, $s1, $s2]
	# Clobbers: [$a0, $v0]
	#
	# Locals:      
	#   - $s0: grid_width
	#   - $s1: temp_width_check
	#   - $s2: temp_modulus_check
	#
	# Structure:        <-- FILL THIS OUT!
	#   read_grid_width
	#   -> [prologue]
	#       -> body
	#          -> while_loop
	#             -> check_min_width
	#             -> check_max_width
	#             -> invalid_width
	#             -> multiple_of_3_check
	#             -> not_multiple_of_3
	#	   -> while_loop_end
	#   -> [epilogue]

read_grid_width__prologue:
	begin
	push	$ra
	push	$s0
	push	$s1
	push	$s2

read_grid_width__body:
read_grid_width__while_loop:
	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_read_grid_width_prompt	# printf("Enter the width of the playing field: ");
	syscall					# "Enter the width of the playing field: "
	
	li	$v0, 5				# syscall 5: read_int
	syscall					
	la	$s0, grid_width
	sw	$v0, 0($s0)			# scanf("%d", &grid_width);

read_grid_width__check_min_width:
	lw	$s1, 0($s0)
	bge	$s1, MIN_GRID_WIDTH, read_grid_width__check_max_width	# if grid_width >= MIN_GRID_WIDTH -> max_width
	j	read_grid_width__invalid_width	

read_grid_width__check_max_width:
	ble $s1, MAX_GRID_WIDTH, read_grid_width__multiple_of_3_check	# if grid_width <= MAX_GRID_WIDTH -> mult_of_3
	j	read_grid_width__invalid_width		

read_grid_width__invalid_width:
	li	$v0, 4				# syscall 4: print_string
	la	$a0, str_read_grid_width_out_of_bounds_1	# "Bad input, the width must be between "
	syscall					# printf("Bad input, the width must be between ");

	li	$v0, 1				# syscall 1: print_int
	la	$a0, MIN_GRID_WIDTH		# "%d"
	syscall					# printf("%d", MIN_GRID_WIDTH);

	li	$v0, 4				# syscall 4: print_string
	la	$a0, str_read_grid_width_out_of_bounds_2	# " and "
	syscall					# printf(" and ");
	
	li	$v0, 1				# syscall 1: print_int
	la	$a0, MAX_GRID_WIDTH		# "%d"
	syscall					# printf("%d", MAX_GRID_WIDTH);

	li	$v0, 11				# syscall 11: print_character
	li	$a0, 10				# "\n"
	syscall					# putchar('\n');

	j	read_grid_width__while_loop	# jump back to start of while loop

read_grid_width__multiple_of_3_check:
	rem	$s2, $s1, BRICK_WIDTH
	bnez	$s2, read_grid_width__not_multiple_of_3
	j	read_grid_width__while_loop_end

read_grid_width__not_multiple_of_3:
	li	$v0, 4				# syscall 4: print_string
	la	$a0, str_read_grid_width_not_multiple	# "Bad input, the grid width must be a multiple of "
	syscall

	li	$v0, 1				# sycall 1: print_int
	la	$a0, BRICK_WIDTH		# "%d"
	syscall					# printf("%d", MIN_GRID_WIDTH);

	li	$v0, 11				# syscall 11: print_character
	li	$a0, 10				# "\n"
	syscall					# putchar('\n');
	j	read_grid_width__while_loop

read_grid_width__while_loop_end:
	li	$v0, 11				# syscall 11: print_character
	li	$a0, 10				# "\n"
	syscall					# putchar('\n');

read_grid_width__epilogue:
	pop	$s2
	pop	$s1
	pop	$s0
	pop	$ra
	end
	jr	$ra


################################################################################
# .TEXT <game_loop>
        .text
game_loop:
	# Subset:   1
	#
	# Frame:    [$ra, $s0, $s1, $s2, $s3, $s4]
	# Uses:     [$v0, $a0, $ra, $s0, $s1, $s2, $s3, $s4]
	# Clobbers: [$v0, $a0]
	#
	# Locals:
	#   - $s0: bricks_destroyed
	#   - $s1: total_bricks
	#   - $s2: no_auto_print
	#   - $s3: score
	#   - $s4: total_active_balls
	#
	# Structure:
	#   game_loop
	#   -> [prologue]
	#       -> body
	#          -> while_loop
	#             -> check_print_con
	#             -> run_command_loop
	#	   -> while_loop_end
	#          -> check_win_con
	#          -> print_win_message
	#          -> print_lose_message
	#          -> print_score
	#   -> [epilogue]

game_loop__prologue:
	begin
	push	$ra
	push	$s0
	push	$s1
	push	$s2
	push	$s3
	push	$s4

game_loop__body:

game_loop__while_con:
	# Load variables
	la	$s0, bricks_destroyed
	lw	$s0, 0($s0)
	
	la	$s1, total_bricks
	lw	$s1, 0($s1)	
	bge 	$s0, $s1, game_loop__check_win_con	# if (bricks_destroyed >= total_bricks) skip to win_con

	jal 	count_total_active_balls	# count_total_active_balls()
	move 	$s4, $v0     

	blez $s4, game_loop__check_win_con      # if (count_total_active_balls() <= 0) skip to win_con

game_loop__check_print_con:
	la	$s2, no_auto_print
	lw	$s2, 0($s2)
	bne 	$s2, 0, game_loop__run_command_loop   		# if (no_auto_print != 0) skip print game
	jal 	print_game               	# call print_game()
            		
game_loop__run_command_loop:
    	jal 	run_command               	# call run_command()
    	beqz	$v0, game_loop__run_command_loop   	# if (run_command() == 0) continue loop

    	j 	game_loop__while_con

game_loop__check_win_con:
	beq 	$s0, $s1, game_loop__print_win_message
	j	game_loop__print_lose_message

game_loop__print_win_message:
	la 	$a0, str_game_loop_win		# "\nYou win! Congratulations!\n"
    	li 	$v0, 4				# syscall 4: print_string
    	syscall					# printf("\nYou win! Congratulations!\n");

   	j game_loop__print_score

game_loop__print_lose_message:
	la 	$a0, str_game_loop_game_over	# "Game over :(\n"
    	li 	$v0, 4				# syscall 4: print_string
    	syscall					# printf("Game over :(\n");

game_loop__print_score:
	la	$s3, score
	lw	$s3, 0($s3)
	
	la 	$a0, str_game_loop_final_score	# "Final score: "
    	li 	$v0, 4				# syscall 4: print_string
    	syscall					# printf("Final score: %d\n", score);

	move 	$a0, $s3			# "%d", score
	li 	$v0, 1				# syscall 1: print_int
	syscall					# printf("%d", score);

	li	$v0, 11				# syscall 11: print_character
	li	$a0, 10				# "\n"
	syscall					# putchar('\n');

game_loop__epilogue:
	pop    $s4
	pop    $s3
	pop    $s2
	pop    $s1
	pop    $s0
	pop    $ra
	end
	jr	$ra


################################################################################
# .TEXT <initialise_game>
        .text
initialise_game:
	# Subset:   1
	#
	# Frame:    [$ra, $s0, $s1, $s2, $s3, $s4, $s5, $s6, $s7]
	# Uses:     [$ra, $s0, $s1, $s2, $s3, $s4, $s5, $s6, $s7, $t0, $t1, $t2, $t3, $t4, $t5, $t6, $t7, $t8, $t9]
	# Clobbers: [$t0, $t1, $t2, $t3, $t4, $t5, $t6, $t7, $t8, $t9]
	#
	# Locals:
	#   - $s0: row
	#   - $s1: col
	#   - $s2: grid_width
	#   - $s3: bricks[row][col]
	#   - $s4: tmp + brick value
	#   - $s5: brick value
	#   - $s6: BRICK_WIDTH
	#   - $s7: tmp
	#   - $t0: ball loop counter
	#   - $t3: ball state
	#   - $t2, $t3, $t4, $t5: grid width calc
	#   - $t6: score
	#   - $t7, $t8: bricks destroyed
	#   - $t9: total bricks calc
	#
	# Structure:
	#   initialise_game
	#   -> [prologue]
	#       -> body
	#          -> init_row_loop
	#          -> row_loop
	#             -> init_col_loop
	#             -> col_loop
	#                -> validate_row
	#                -> set_brick_0
	#             -> next_col
	#          -> next_row
	#          -> init_bricks_end
	#          -> init_ball_loop
	#          -> inc_ball_loop
	#          -> init_balls_done
	#          -> set_paddle_mid
	#          -> set_values
	#          -> print_screen
	#   -> [epilogue]

initialise_game__prologue:
	begin
	push	$ra
	push	$s0
	push	$s1
	push	$s2
	push	$s3
	push	$s4
	push	$s5
	push	$s6
	push	$s7

initialise_game__body:

initialise_game__init_row_loop:
	li 	$s0, 0               		# int row = 0;

initialise_game__row_loop:
	# if row >= GRID_HEIGHT skip to initialise_game__init_bricks_end
	bge 	$s0, GRID_HEIGHT, initialise_game__init_bricks_end	

initialise_game__init_col_loop:
    	li 	$s1, 0                		# int col = 0;
    	la 	$s2, grid_width
	lw 	$s2, 0($s2)       		# load grid_width into $s2

initialise_game__col_loop:
	bge 	$s1, $s2, initialise_game__next_row	# if col >= grid_width skip to initialise_game__next_row
    	la	$s3, bricks
    	mul 	$s4, $s0, MAX_GRID_WIDTH 	# row * MAX_GRID_WIDTH
    	add 	$s4, $s4, $s1        		# row * MAX_GRID_WIDTH + col
    	add 	$s3, $s3, $s4        		# s3 = &bricks[row][col]

initialise_game__validate_row:
	li 	$s4, BRICK_ROW_START
    	li 	$s5, BRICK_ROW_END
	# if row < BRICK_ROW_START skip to initialise_game__set_brick_0
	blt 	$s0, $s4, initialise_game__set_brick_0		
	# if row > BRICK_ROW_END skip to initialise_game__set_brick_0
   	bgt 	$s0, $s5, initialise_game__set_brick_0		

	# Set bricks[row][col] = 1 + ((col / BRICK_WIDTH) % 10)
    	li 	$s6, BRICK_WIDTH                
    	div	$s1, $s6	      		# $s4 = col / BRICK_WIDTH
	mflo	$s4
    	li 	$s7, 10             
    	div 	$s4, $s7       			# $s4 = (col / BRICK_WIDTH) % 10
	mfhi	$s4
    	addi	$s4, $s4, 1       		# $s4 = 1 + ((col / BRICK_WIDTH) % 10)
    	sb 	$s4, 0($s3)          		# bricks[row][col] = $s4
    	j 	initialise_game__next_col

initialise_game__set_brick_0:
    	sb 	$zero, 0($s3)         		# bricks[row][col] = 0
initialise_game__next_col:
    	addi 	$s1, $s1, 1			# col++
    	j 	initialise_game__col_loop

initialise_game__next_row:
    	addi 	$s0, $s0, 1			# row++
    	j 	initialise_game__row_loop

initialise_game__init_bricks_end:
	li 	$t0, 0                		# int i = 0;
	li  	$t1, MAX_BALLS             	# Load MAX_BALLS into $t1

initialise_game__init_ball_loop:
	# if i >= MAX_BALLS, skp to initialise_game__init_balls_done
   	bge 	$t0, $t1, initialise_game__init_balls_done  	
   	la  	$t2, balls                  	# Load balls array into $t2
   	mul 	$t4, $t0, SIZEOF_BALL             # i * SIZEOF_BALL
   	add 	$t2, $t2, $t4              	# address of balls[i]
	li	$t3, BALL_NONE
   	sw  	$t3, BALL_STATE_OFFSET($t2)   	# Set balls[i].state to BALL_NONE

initialise_game__inc_ball_loop:
	addi	$t0, $t0, 1               	# i++
   	j   	initialise_game__init_ball_loop # Repeat the loop

initialise_game__init_balls_done:
    	jal 	spawn_new_ball			# spawn_new_ball();
	
initialise_game__set_paddle_mid:
   	la  	$t2, grid_width             	
   	lw  	$t3, 0($t2)                 	# Load grid_width - $t3
   	li  	$t4, PADDLE_WIDTH           	# Load PADDLE_WIDTH - $t4
   	sub 	$t3, $t3, $t4               	# (grid_width - PADDLE_WIDTH)
   	addi	$t3, $t3, 1                	# (grid_width - PADDLE_WIDTH) + 1
   	div 	$t3, $t3, 2                 	# (grid_width - PADDLE_WIDTH + 1) / 2
   	la  	$t5, paddle_x               	# paddle_x - $t5
   	sw  	$t3, 0($t5)            	     	

initialise_game__set_values:
	la  	$t6, score                  	# load address of score - $t6
    	sw  	$zero, 0($t6)              	# set score to 0
	
	la  	$t7, bricks_destroyed        	# load address of bricks_destroyed - $t7
    	sw  	$zero, 0($t7)                	# set bricks_destroyed to 0

	 # total_bricks = (BRICK_ROW_END - BRICK_ROW_START + 1) * (grid_width / BRICK_WIDTH)
    	li  	$t8, BRICK_ROW_END          	# load BRICK_ROW_END - $t8
    	li  	$t9, BRICK_ROW_START        	# load BRICK_ROW_START - $t9
    	sub 	$t8, $t8, $t9               	# calc (BRICK_ROW_END - BRICK_ROW_START)
    	addi	$t8, $t8, 1                	# (BRICK_ROW_END - BRICK_ROW_START) + 1
    	la  	$t2, grid_width             	# load address of grid_width - $t2
    	lw  	$t3, 0($t2)                 	# load grid_width - $t3
    	li  	$t4, BRICK_WIDTH            	# load BRICK_WIDTH - $t4
    	div 	$t3, $t3, $t4               	# calc (grid_width / BRICK_WIDTH)
	# mul (BRICK_ROW_END - BRICK_ROW_START + 1) * (grid_width / BRICK_WIDTH)
    	mul 	$t8, $t8, $t3               	
    	la  	$t5, total_bricks           	# load address of total_bricks - $t5
    	sw  	$t8, 0($t5)                 	# set total_bricks

initialise_game__print_screen:
	# num_screen_updates = 0
    	la  	$t6, num_screen_updates     	# load address of num_screen_updates - $t6
    	sw  	$zero, 0($t6)               	# Set num_screen_updates to 0

    	# whole_screen_update_needed = TRUE
    	la  	$t7, whole_screen_update_needed # load address of whole_screen_update_needed - $t7
    	li  	$t8, TRUE                   	# load TRUE - $t8
    	sw  	$t8, 0($t7)                 	# Set whole_screen_update_needed to TRUE

    	# no_auto_print = 0
    	la  	$t9, no_auto_print          	# load address of no_auto_print - $t9
    	sw  	$zero, 0($t9)               	# set no_auto_print to 0

initialise_game__epilogue:
	pop	$s7
	pop	$s6
	pop	$s5
	pop	$s4
	pop	$s3
	pop	$s2
	pop	$s1
	pop	$s0
	pop	$ra
	end
	jr	$ra


################################################################################
# .TEXT <move_paddle>
        .text
move_paddle:
	# Subset:   1
	#
	# Frame:    [$ra, $s0, $s1, $s2]
	# Uses:     [$a0, $t0, $t1, $t2, $t3, $t5, $t6, $t7, $t8]
	# Clobbers: [$t0, $t1, $t2, $t3, $t5, $t6, $t7, $t8]
	#
	# Locals:
	#   - $s1: direction
	#   - $s0: paddle_x
	#   - $s2: direction_indicator
	#   - $t0: updated_paddle_x
	#   - $t1: grid_width
	#   - $t2: paddle_x_plus_width
	#   - $t3: direction_plus_two
	#   - $t6: paddle_x_minus_indicator
	#   - $t7: paddle_x_plus_width_minus_indicator
	#   - $t8: restored_paddle_x
	#
	# Structure:
	#   move_paddle
	#   -> [prologue]
	#       -> body
	#          -> edge_check
	#          -> screen_update
	#   -> [epilogue]

move_paddle__prologue:
	begin
	push	$ra
	push	$s0
	push	$s1
	push	$s2

move_paddle__body:
	move	$s1, $a0
	la	$s0, paddle_x
	lw	$t0, 0($s0)
	add	$t0, $t0, $s1			# paddle_x += direction;
	sw      $t0, 0($s0)         		# store paddle_x

	blt     $t0, $zero, move_paddle__edge_reached  	# If paddle_x < 0, move_paddle__edge_reached
	lw      $t1, grid_width      		# Load grid_width - $t1
    	addi    $t2, $t0, PADDLE_WIDTH  	# Calculate paddle_x + PADDLE_WIDTH
	# If paddle_x + PADDLE_WIDTH > grid_width, move_paddle__edge_reached
   	bgt    	$t2, $t1, move_paddle__edge_reached  	

move_paddle__screen_update:
	jal	check_ball_paddle_collision	# check_ball_paddle_collision();

	add     $t3, $s1, 2           		# direction + 2
    	div     $t3, 2         			# (direction + 2) / 2, direction_indicator
	mflo	$s2				# int direction_indicator = (direction + 2) / 2;
	lw      $t5, 0($s0)         		# Load paddle_x - $t5
   	sub     $t6, $t5, $s2         		# paddle_x - direction_indicator
 	move    $a0, $t6              		# first argument
   	li      $a1, PADDLE_ROW       		# second argument
	jal     register_screen_update  	# register_screen_update(paddle_x - direction_indicator, PADDLE_ROW);

	add     $t7, $t5, PADDLE_WIDTH		# paddle_x + PADDLE_WIDTH
    	sub     $t7, $t7, $s2         		# paddle_x + PADDLE_WIDTH - direction_indicator
	move    $a0, $t7              		# first argument
    	li      $a1, PADDLE_ROW       		# second argument
	# register_screen_update(paddle_x + PADDLE_WIDTH - direction_indicator, PADDLE_ROW);
    	jal     register_screen_update		
    	
    	j       move_paddle__epilogue            

move_paddle__edge_reached:
    	lw      $t8, paddle_x         		# load paddle_x - $t8
    	sub     $t8, $t8, $s1         		# paddle_x - direction
    	sw      $t8, paddle_x         		# store paddle_x

move_paddle__epilogue:
	pop	$s2
	pop	$s1
	pop	$s0 
	pop	$ra
	end
	jr	$ra


################################################################################
# .TEXT <count_total_active_balls>
        .text
count_total_active_balls:
	# Subset:   1
	#
	# Frame:    [...]   <-- FILL THESE OUT!
	# Uses:     [...]
	# Clobbers: [...]
	#
	# Locals:           <-- FILL THIS OUT!
	#   - ...
	#
	# Structure:        <-- FILL THIS OUT!
	#   count_total_active_balls
	#   -> [prologue]
	#       -> body
	#   -> [epilogue]

count_total_active_balls__prologue:
	begin
	push	$ra
	push	$s0
	push	$s1
	push	$s2
	push	$s3
	push	$s4
	push	$s5
	push	$s6
	push	$s7

count_total_active_balls__body:
	li      $s0, 0                 		# int count = 0;
        li      $s1, 0                 		# int i = 0;

count_total_active_balls__count_loop:
        li      $s3, MAX_BALLS			# load MAX_BALLS value
        bge     $s1, $s3, count_total_active_balls__return     # if i >= MAX_BALLS, end loop

        # calc address of balls[$s1].state
	la      $s2, balls             		# load address of balls array
        li      $s4, SIZEOF_BALL       		
        mul     $s5, $s1, $s4          		# $s1 * SIZEOF_BALL
        add     $s6, $s2, $s5          		# base + offset

        # Load state and check if it's not BALL_NONE
        lb      $s7, BALL_STATE_OFFSET($s6)     # load balls[i].state 
        li      $t0, BALL_NONE         		# load BALL_NONE
	# if state == BALL_NONE, skip to count_total_active_balls__count_reset
        beq     $s7, $t0, count_total_active_balls__count_reset 

        addi    $s0, $s0, 1			# count++;

count_total_active_balls__count_reset:
        addi    $s1, $s1, 1			# i++;
        j       count_total_active_balls__count_loop

count_total_active_balls__return:
	move	$v0, $s0

count_total_active_balls__epilogue:
	pop 	$s7
	pop 	$s6
	pop 	$s5
	pop 	$s4
	pop 	$s3
	pop 	$s2
	pop 	$s1
	pop 	$s0
	pop 	$ra
	end
	jr	$ra


################################################################################
# .TEXT <print_cell>
        .text
print_cell:
	# Subset:   1
	#
	# Frame:    [$ra, $s0, $s1, $s2]
	# Uses:     [$a0, $a1, $v0, $t0, $t2, $t3, $t4, $t6, $t7, $t8]
	# Clobbers: [$t0, $t2, $t3, $t4, $t6, $t7, $t8]
	#
	# Locals:
	#   - $s1: row
	#   - $s2: col
	#   - $s0: ball_count
	#   - $t0: temp_ball_count_check
	#   - $t2: temp_paddle_row_check
	#   - $t3: paddle_x
	#   - $t4: paddle_x_plus_width
	#   - $t6: grid_index
	#   - $t7: brick_address
	#   - $t8: brick_value
	#
	#   print_cell
	#   -> [prologue]
	#       -> body
	#          -> check_ball_count
	#          -> check_range
	#          -> check_bricks
	#          -> many_ball
	#          -> one_ball
	#          -> empty
	#   -> [epilogue]

print_cell__prologue:
	begin
	push	$ra
	push	$s0
	push	$s1
	push	$s2

print_cell__body:
	move	$s1, $a0			# int row
	move	$s2, $a1			# int col
	jal  	count_balls_at_coordinate
    	move 	$s0, $v0              		# load ball_count in $s0

print_cell__check_ball_count:
	li	$t0, 1
	bgt	$s0, $t0, print_cell__many_ball	# if ball_count > 1 skip to print_cell__many_ball
	beq  	$s0, $t0, print_cell__one_ball 	# if ball_count == 1 skip to print_cell__one_ball

print_cell__check_range:
	li   	$t2, PADDLE_ROW
    	bne  	$s1, $t2, print_cell__check_bricks	# if row != PADDLE_ROW skip to print_cell__check_bricks
    	lw   	$t3, paddle_x                     	
    	add  	$t4, $t3, PADDLE_WIDTH        		# paddle_x + PADDLE_WIDTH
    	blt  	$s2, $t3, print_cell__check_bricks 	# if col < paddle_x skip to print_cell__check_bricks
	# if (col >= paddle_x + PADDLE_WIDTH) skip to print_cell__check_bricks
    	bge  	$s2, $t4, print_cell__check_bricks	
	
	# return PADDLE_CHAR
	li   	$v0, PADDLE_CHAR                  
    	j    	print_cell__epilogue

print_cell__check_bricks:
    	# check if brick exist at (row, col)
    	mul  	$t6, $s1, MAX_GRID_WIDTH	# row * MAX_GRID_WIDTH
    	add  	$t6, $t6, $s2			# row * MAX_GRID_WIDTH + col
    	la   	$t7, bricks	
    	add  	$t7, $t7, $t6			# address of bricks[row][col]
    	lb   	$t8, 0($t7)			# load bricks[row][col]	
    	beq  	$t8, $zero, print_cell__empty	# if (bricks[row][col] == 0) skip to print_cell__empty

    	# return ('0' + (bricks[row][col] - 1))
    	sub  	$t8, $t8, 1			
    	addi  	$v0, $t8, 48			# return '0' + (bricks[row][col] - 1)
    	j    	print_cell__epilogue

print_cell__many_ball:
	li	$v0, MANY_BALL_CHAR
    	j    	print_cell__epilogue

print_cell__one_ball:
	li	$v0, ONE_BALL_CHAR
   	j    	print_cell__epilogue

print_cell__empty:
	li	$v0, EMPTY_CHAR

print_cell__epilogue:
	pop	$s2
	pop	$s1
	pop	$s0
	pop	$ra
	end
	jr	$ra


################################################################################
# .TEXT <register_screen_update>
        .text
register_screen_update:
	# Frame:    [$ra, $s0, $s1, $s2, $s3, $s4, $s5, $s6, $s7]
	# Uses:     [$a0, $a1, $t0, $s1, $s2, $s3, $s4, $s5, $s6, $s7]
	# Clobbers: [$t0, $s1, $s2, $s3, $s4, $s5, $s6, $s7]
	#
	# Locals:
	#   - $s1: whole_screen_update_needed
	#   - $s2: num_screen_updates
	#   - $s3: current_num_screen_updates
	#   - $s4: max_screen_updates
	#   - $s5: screen_updates_base
	#   - $s6: offset
	#   - $s7: screen_update_address
	#
	# Structure:
	#   register_screen_update
	#   -> [prologue]
	#       -> body
	#          -> register_screen_update__whole_screen_update_1
	#   -> [epilogue]

register_screen_update__prologue:
	begin
	push	$ra
	push	$s0
	push	$s1
	push	$s2
	push	$s3
	push	$s4
	push	$s5
	push	$s6
	push	$s7

register_screen_update__body:
	la      $t0, whole_screen_update_needed 
    	lw   	$s1, 0($t0)           		# load whole_screen_update_needed
    	bnez 	$s1, register_screen_update__epilogue  	# if whole_screen_update_needed != 0 then return;

    	la   	$s2, num_screen_updates  	
    	lw   	$s3, 0($s2)			# load num_screen_updates
    	li   	$s4, MAX_SCREEN_UPDATES		# load MAX_SCREEN_UPDATES
    	
	# if num_screen_updates >= MAX_SCREEN_UPDATES skip to register_screen_update__whole_screen_update_1
	bge  	$s3, $s4, register_screen_update__whole_screen_update_1 	

    	# update screen_updates
    	la   	$s5, screen_updates		# la screen_updates
    	mul  	$s6, $s3, SIZEOF_SCREEN_UPDATE  # calc offset (num_screen_updates * SIZEOF_SCREEN_UPDATE)
    	add  	$s7, $s5, $s6			# calc address of screen_updates[num_screen_updates]

    	sw   	$a0, SCREEN_UPDATE_X_OFFSET($s7)	# screen_updates[num_screen_updates].x = x;

    	sw   	$a1, SCREEN_UPDATE_Y_OFFSET($s7)  	# screen_updates[num_screen_updates].y = y;

    	addi 	$s3, $s3, 1			# num_screen_updates++;
    	sw   	$s3, 0($s2)

    	j    register_screen_update__epilogue  	

register_screen_update__whole_screen_update_1:
    	li   	$s1, TRUE             
    	sw   	$s1, 0($t0)  

register_screen_update__epilogue:
	pop	$s7
	pop	$s6
	pop	$s5
	pop	$s4
	pop	$s3
	pop	$s2
	pop	$s1
	pop	$s0
	pop	$ra
	end
	jr	$ra


################################################################################
# .TEXT <count_balls_at_coordinate>
        .text
count_balls_at_coordinate:
	# Subset:   2
	#
	# Frame:    [$ra, $s0, $s1, $s2, $s3, $s4, $s5, $s6, $s7]
	# Uses:     [$a0, $a1, $t0, $t1, $t2, $t3, $t4, $s0, $s1, $s2, $s3, $s5, $s6, $s7]
	# Clobbers: [$t0, $t1, $t2, $t3, $t4, $s0, $s1, $s2, $s3, $s7]
	#
	# Locals:
	#   - $s0: count
	#   - $s1: i
	#   - $s2: balls_base_address
	#   - $s3: max_balls
	#   - $s4: sizeof_ball
	#   - $s5: row
	#   - $s6: col
	#   - $s7: offset
	#
	# Structure:
	#   count_balls_at_coordinate
	#   -> [prologue]
	#       -> body
	#          -> count_loop
	#          -> count_reset
	#          -> return
	#   -> [epilogue]

count_balls_at_coordinate__prologue:
       	begin
	push    $ra
	push    $s0
	push    $s1
	push    $s2
	push    $s3
	push    $s4
	push    $s5
	push    $s6
	push    $s7

count_balls_at_coordinate__body:
	li      $s0, 0				# int count = 0;
	li      $s1, 0				# int i = 0;
	move    $s5, $a0			# row
	move    $s6, $a1			# col

count_balls_at_coordinate__count_loop:
	li      $s3, MAX_BALLS			# load MAX_BALLS value
	bge     $s1, $s3, count_balls_at_coordinate__return  # if i >= MAX_BALLS, end loop	
	
	# calc address of balls[$s1]
	la      $s2, balls			# load address of balls array
	li      $s4, SIZEOF_BALL
	mul     $s7, $s1, $s4			# $s1 * SIZEOF_BALL
	add     $t0, $s2, $s7			# base + offset	
	
	# load state and check if it's not BALL_NONE
	lb      $t1, BALL_STATE_OFFSET($t0)	# load balls[i].state
	li      $t2, BALL_NONE			# load BALL_NONE
	beq     $t1, $t2, count_balls_at_coordinate__count_reset	# if state == BALL_NONE, skip to reset	
	
	# check if balls[i].y == row
	lw      $t3, BALL_Y_OFFSET($t0)		# load balls[i].y
	bne     $t3, $s5, count_balls_at_coordinate__count_reset	# if y != row, skip to reset	
	
	# check if balls[i].x == col
	lw      $t4, BALL_X_OFFSET($t0)		# load balls[i].x
	bne     $t4, $s6, count_balls_at_coordinate__count_reset	# if x != col, skip to reset	
	addi    $s0, $s0, 1			# count++;	

count_balls_at_coordinate__count_reset:
       	addi    $s1, $s1, 1			# i++;
       	j       count_balls_at_coordinate__count_loop

count_balls_at_coordinate__return:
       	move    $v0, $s0

count_balls_at_coordinate__epilogue:
	pop     $s7
	pop     $s6
	pop     $s5
	pop     $s4
	pop     $s3
	pop     $s2
	pop     $s1
	pop     $s0
	pop     $ra
	end
	jr	$ra


################################################################################
# .TEXT <print_game>
        .text
print_game:
	# Subset:   2
	#
	# Frame:    [$ra, $s0, $s1, $s3, $s5, $s6, $s7]
	# Uses:     [$a0, $a1, $v0, $s0, $s1, $s5, $s6, $s7]
	# Clobbers: [$a0, $a1, $v0, $s0, $s1, $s3, $s5, $s6, $s7]
	#
	# Locals:
	#   - $s0: score
	#   - $s1: grid_width
	#   - $s5: row
	#   - $s6: grid_height
	#   - $s7: col
	#
	# Structure:
	#   print_game
	#   -> [prologue]
	#       -> body
	#          -> init_row_loop
	#          -> row_loop
	#             -> init_col_loop
	#             -> col_loop
	#                -> print_top_char
	#                -> print_side_char
	#                -> next_col
	#             -> new_line
	#   -> [epilogue]

print_game__prologue:
	begin
	push    $ra
	push    $s0
	push    $s1
	push    $s3
	push    $s5
	push    $s6
	push    $s7

print_game__body:
	lw      $s0, score          		# $s0 = score
	
	la      $a0, str_print_game_score
	li      $v0, 4
	syscall					# printf(" SCORE: ");

	move    $a0, $s0
	li      $v0, 1
	syscall					# printf("%d", score);
	
	li      $a0, 10
	li      $v0, 11
	syscall					# putchar("\n");

print_game__init_row_loop:
	li      $s5, -1              		# int row = -1;
	li      $s6, GRID_HEIGHT     		# $s6 = GRID_HEIGHT

print_game__row_loop:
	bge     $s5, $s6, print_game__epilogue 	# if row >= GRID_HEIGHT, exit loop

print_game__init_col_loop:	
	lw      $s1, grid_width        		# load grid_width
	li      $s7, -1              		# int col = -1;

print_game__col_loop:
	bgt     $s7, $s1, print_game__new_line 	# if col > grid_width, print newline and go to next row	

	beq     $s5, -1, print_game__print_top_char 	# if row == -1, print top char
	beq     $s7, -1, print_game__print_side_char	# if col == -1, print side char
	beq     $s7, $s1, print_game__print_side_char	# if col == grid_width, print side char

	# else print cell
	move    $a0, $s5
	move    $a1, $s7
	jal     print_cell           		# call print_cell(row, col)
	move    $a0, $v0             		# move result to $a0
	li      $v0, 11
	syscall

	j       print_game__next_col 		

print_game__print_top_char:
	li      $a0, GRID_TOP_CHAR
	li      $v0, 11
	syscall					# putchar(GRID_TOP_CHAR);

	j       print_game__next_col

print_game__print_side_char:
	li      $a0, GRID_SIDE_CHAR	
	li      $v0, 11
	syscall					# putchar(GRID_SIDE_CHAR);

print_game__next_col:
	addi    $s7, $s7, 1          		# col++;
	j       print_game__col_loop

print_game__new_line:
	li      $a0, 10
	li      $v0, 11
	syscall					# putchar('\n');

	addi    $s5, $s5, 1          		# row++;
	j       print_game__row_loop

print_game__epilogue:
	pop     $s7
	pop     $s6
	pop     $s5
	pop     $s3
	pop     $s1
	pop     $s0
	pop     $ra
	end
	jr	$ra


################################################################################
# .TEXT <spawn_new_ball>
        .text
spawn_new_ball:
	# Subset:   2
	#
	# Frame:    [$ra, $s0, $s1, $s2, $s3, $s4, $s5, $s6, $s7]
	# Uses:     [$a0, $a1, $t0, $t1, $t2, $t3, $t4, $t5, $t6, $t7, $t8, $t9, $s0, $s1, $s2, $s3, $s4, $s6, $s7]
	# Clobbers: [$t0, $t1, $t2, $t3, $t4, $t5, $t6, $t7, $t8, $t9, $s0, $s1, $s2, $s3, $s4, $s6, $s7]
	#
	# Locals:
	#   - $s0: balls_base_address
	#   - $s1: max_balls
	#   - $s2: ball_none
	#   - $s3: i
	#   - $s4: new_ball
	#   - $s5: half_value
	#   - $s6: grid_width
	#   - $s7: offset
	#
	# Structure:
	#   spawn_new_ball
	#   -> [prologue]
	#       -> body
	#          -> search_loop
	#          -> check_new_ball
	#          -> even_grid_width
	#          -> end
	#   -> [epilogue]

spawn_new_ball__prologue:
	begin
	push	$ra
	push	$s0
	push	$s1
	push	$s2
	push	$s3
	push	$s4
	push	$s5
	push	$s6
	push	$s7

spawn_new_ball__body:
    	move	$s4, $zero         		# new_ball (NULL)

    	li	$s3, 0         			# int i = 0;
	li      $s1, MAX_BALLS     		# $s1 = MAX_BALLS
    	li      $s2, BALL_NONE     		# $s2 = BALL_NONE

spawn_new_ball__search_loop:
	bge     $s3, $s1, spawn_new_ball__check_new_ball 	# if i >= MAX_BALLS, check new_ball
	
	la      $s0, balls         		
	mul     $t0, $s3, SIZEOF_BALL  		# i * SIZEOF_BALL
	add     $t1, $s0, $t0          		# &balls[i]
	lb      $t2, BALL_STATE_OFFSET($t1) 	# $t2 = balls[i].state
	
	bne     $t2, $s2, spawn_new_ball__search_loop_iterate # if balls[i].state != BALL_NONE, continue
	move    $s4, $t1               		# new_ball = &balls[i]

	j       spawn_new_ball__check_new_ball	

spawn_new_ball__search_loop_iterate:
	addi    $s3, $s3, 1            		# i++
	j       spawn_new_ball__search_loop	

spawn_new_ball__check_new_ball:
	beq  	$s4, $zero, spawn_new_ball__no_new_ball	# if new_ball == NULL, return FALSE

	li	$t3, BALL_NORMAL
	sb   	$t3, BALL_STATE_OFFSET($s4) 	# new_ball->state = BALL_NORMAL

	li   	$t4, PADDLE_ROW - 1
	sw	$t4, BALL_Y_OFFSET($s4)  	# new_ball->y = PADDLE_ROW - 1

	lw   	$s6, grid_width
	div  	$s6, $s6, 2   
	mflo	$t6
	sw   	$t6, BALL_X_OFFSET($s4)  	# new_ball->x = grid_width / 2

	li	$t5, BALL_FRACTION
	div 	$t7, $t5, 2  
	mflo	$t7
	sw   	$t7, BALL_X_FRAC_OFFSET($s4) 	# new_ball->x_fraction = BALL_FRACTION / 2
	sw	$t7, BALL_Y_FRAC_OFFSET($s4) 	# new_ball->y_fraction = BALL_FRACTION / 2

	move 	$a0, $t6               		# arg 1: new_ball->x
	move 	$a1, $t4               		# arg 2: new_ball->y
	jal  	register_screen_update 		# call register_screen_update

	li	$t5, BALL_FRACTION
	li	$t9, BALL_SIM_STEPS
	div	$t8, $t5, $t9
	neg	$t8
	sw	$t8, BALL_DY_OFFSET($s4) 	# new_ball->dy = -BALL_FRACTION / BALL_SIM_STEPS

	li  	$t5, BALL_FRACTION
	li  	$t9, BALL_SIM_STEPS
	div 	$t7, $t5, $t9
	div 	$s7, $t7, 4
	sw      $s7, BALL_DX_OFFSET($s4) 	# new_ball->dx = BALL_FRACTION / BALL_SIM_STEPS / 4 (or negative)

	lw	$t5, grid_width
	li	$s5, 2
    	div	$t5, $s5
	mfhi 	$s6
	beq  	$s6, $zero, spawn_new_ball__even_grid_width	# if grid_width % 2 == 0
	j	spawn_new_ball__end

spawn_new_ball__even_grid_width:
	neg	$s7         			# make dx negative
 	sw      $s7, BALL_DX_OFFSET($s4) 	# new_ball->dx = BALL_FRACTION / BALL_SIM_STEPS / 4 (or negative)

 	li      $v0, TRUE
 	j       spawn_new_ball__end

spawn_new_ball__no_new_ball:
    	li      $v0, FALSE
	j	spawn_new_ball__epilogue

spawn_new_ball__end:
	li	$v0, TRUE

spawn_new_ball__epilogue:
	pop     $s7	
	pop     $s6
	pop     $s5
	pop     $s4
	pop     $s3
	pop     $s2
	pop     $s1
	pop     $s0
	pop     $ra
	end
	jr	$ra


################################################################################
# .TEXT <move_balls>
        .text
move_balls:
	# Subset:   2
	#
	# Frame:    [$ra, $s0, $s1, $s2, $s3]
	# Uses:     [$a0, $a1, $a2, $a3, $t0, $s0, $s1, $s2, $s3]
	# Clobbers: [$a0, $a1, $a2, $a3, $t0, $s0, $s1, $s2, $s3]
	#
	# Locals:
	#   - $s0: sim_steps
	#   - $s1: step
	#   - $s2: i
	#   - $s3: ball_address
	#
	# Structure:
	#   move_balls
	#   -> [prologue]
	#       -> body
	#          -> step_loop_init
	#          -> step_loop
	#             -> ball_loop
	#                -> i_loop_body
	#                -> incr_ball_loop
	#             -> incr_step_loop
	#   -> [epilogue]

move_balls__prologue:
       begin
       push    $ra
       push    $s0
       push    $s1
       push    $s2
       push    $s3


move_balls__body:
move_balls__step_loop_init:
       move    $s0, $a0                         # sim_steps
       li      $s1, 0				# int step = 0;
      
move_balls__step_loop:
       bge     $s1, $s0, move_balls__epilogue                          

       li      $s2, 0				# int i = 0;

move_balls__ball_loop:
       bge     $s2, MAX_BALLS, move_balls__incr_step_loop         

move_balls__i_loop_body:
       
       mul     $t0, $s2, SIZEOF_BALL		# offset = i * SIZEOF_BALL
       la      $s3, balls($t0)			# address of current ball           
       lb      $t0, BALL_STATE_OFFSET($s3)   	# address of current ball                          

	# if ball state == BALL_NONE, go to next ballmove_balls__incr_ball_loop	
       beq     $t0, BALL_NONE, move_balls__incr_ball_loop	


       la      $a0, ($s3)			# arg0: address of current ball 
       li      $a1, VERTICAL			# arg1: VERTICAL
       la      $a2, BALL_Y_FRAC_OFFSET($s3)	# arg2: &ball->y_fraction
       lw      $a3, BALL_DY_OFFSET($s3)		# arg3: ball->dy
       jal     move_ball_in_axis		# move_ball_in_axis(ball, VERTICAL, &ball->y_fraction, ball->dy);


       la      $a0, ($s3)                  	# arg0: address of current ball
       li      $a1, HORIZONTAL             	# arg1: HORIZONTAL
       la      $a2, BALL_X_FRAC_OFFSET($s3)	# arg2: &ball->x_fraction
       lw      $a3, BALL_DX_OFFSET($s3)    	# arg3: ball->dx
       jal     move_ball_in_axis		# move_ball_in_axis(ball, HORIZONTAL, &ball->x_fraction, ball->dx);


       lw      $t0, BALL_Y_OFFSET($s3)                                
       ble     $t0, GRID_HEIGHT, move_balls__incr_ball_loop               


       li      $t0, BALL_NONE
       sb      $t0, BALL_STATE_OFFSET($s3)     	# ball->state = BALL_NONE;


move_balls__incr_ball_loop:
       addi    $s2, 1				# i++;
       j       move_balls__ball_loop		# goto move_balls__ball_loop


move_balls__incr_step_loop:
       addi    $s1, 1				# step++;
       j       move_balls__step_loop		# goto move_balls__step_loop

move_balls__epilogue:
       pop     $s3
       pop     $s2
       pop     $s1
       pop     $s0
       pop     $ra
       end
       jr      $ra




################################################################################
# .TEXT <move_ball_in_axis>
        .text
move_ball_in_axis:
	# Subset:   3
	#
	# Frame:    [$ra, $s0, $s1, $s2, $s3, $s4, $s5, $s6]
	# Uses:     [$a0, $a1, $a2, $a3, $s0, $s1, $s2, $s3, $s4, $s6]
	# Clobbers: [$a0, $a1, $a2, $a3, $s0, $s1, $s2, $s3, $s4, $s6]
	#
	# Locals:
	#   - $s0: ball
	#   - $s1: axis
	#   - $s2: fraction
	#   - $s3: delta
	#   - $s4: fraction_value
	#   - $s6: ball_fraction
	#
	# Structure:
	#   move_ball_in_axis
	#   -> [prologue]
	#       -> body
	#          -> loop
	#             -> fraction_less_than_0
	#             -> fraction_greater_eq_ball_fraction
	#   -> [epilogue]

move_ball_in_axis__prologue:
	begin
	push 	$ra
	push	$s0
	push	$s1
	push	$s2
	push	$s3
	push	$s4
	push	$s5
	push	$s6

move_ball_in_axis__body:
	move    $s0, $a0          		# ball
	move    $s1, $a1      			# axis    
	move    $s2, $a2          		# *fraction
	move	$s3, $a3     			# delta     
	
	 # *fraction += delta
	lw      $s4, 0($s2)       		# *fraction
	add     $s4, $s4, $s3     		# $s4 += delta
	sw      $s4, 0($s2)       		# *fraction = $s4

move_ball_in_axis__loop:
	# if (*fraction < 0)
	li      $s6, BALL_FRACTION     		# $s6 = BALL_FRACTION
	blt    	$s4, 0, move_ball_in_axis__fraction_less_than_0

	# else if (*fraction >= BALL_FRACTION)
	li      $s6, BALL_FRACTION     		# $s6 = BALL_FRACTION
	bge     $s4, $s6, move_ball_in_axis__fraction_greater_eq_ball_fraction

	# else break
	j       move_ball_in_axis__epilogue

move_ball_in_axis__fraction_less_than_0:
	# *fraction += BALL_FRACTION
	add     $s4, $s4, $s6     		# $s4 += BALL_FRACTION
	sw      $s4, 0($s2)       		# *fraction = $s4
	
	# move_ball_one_cell(ball, axis, -1)
	move	$a0, $s0
	move	$a1, $s1
	li      $a2, -1           		
	jal     move_ball_one_cell
	j       move_ball_in_axis__loop

move_ball_in_axis__fraction_greater_eq_ball_fraction:
	# *fraction -= BALL_FRACTION
	sub     $s4, $s4, $s6     		# $s4 -= BALL_FRACTION
	sw      $s4, 0($s2)       		# *fraction = $s4

	# move_ball_one_cell(ball, axis, 1)
	move	$a0, $s0
	move	$a1, $s1
	li      $a2, 1            		
	jal     move_ball_one_cell
	j       move_ball_in_axis__loop

move_ball_in_axis__epilogue:
	pop	$s6
	pop 	$s5
	pop 	$s4
	pop 	$s3
	pop 	$s2
	pop 	$s1
	pop 	$s0
	pop 	$ra
	end
	jr	$ra


################################################################################
# .TEXT <hit_brick>
        .text
hit_brick:
	# Subset:   3
	#
	# Frame:    [$ra, $s0, $s1, $s2, $s3, $s4, $s5]
 	# Uses:     [$a0, $a1, $s0, $s1, $s2, $s3, $s4, $s5, $s6, $t4, $t5, $t6, $t7, $v0]
 	# Clobbers: [$a0, $a1, $s0, $s1, $s2, $s3, $s4, $s5, $s6, $t4, $t5, $t6, $t7, $v0]
 	#
 	# Locals:
 	#   - $s0: row
 	#   - $s1: column
 	#   - $s2: brick_offset
 	#   - $s3: brick_type
 	#   - $s4: grid_width
 	#   - $s5: bricks_base_address
 	#   - $s6: loop_index
 	#
 	# Structure:
 	#   hit_brick
 	#   -> [prologue]
 	#       -> body
 	#          -> right_loop
 	#             -> destroy_right
 	#             -> right_loop_incr
 	#          -> left_loop_init
 	#          -> left_loop
 	#             -> destroy
 	#          -> destroy
 	#   -> [epilogue]

hit_brick__prologue:
    begin
        push 	$ra                   
        push 	$s0
        push 	$s1
        push 	$s2
        push 	$s3
        push 	$s4
        push 	$s5

hit_brick__body:
	la      $s4, grid_width        		# Address of grid width
    	la      $s5, bricks 			# Address of bricks array
    	lw      $s4, 0($s4) 			# Load grid width into $s4
	move    $s0, $a0    			# Row from input
	move    $s1, $a1    			# Column from input
	mul     $s2, $s0, MAX_GRID_WIDTH 	# Calculate offset in brick array
	add     $s2, $s2, $s1
	add     $s5, $s5, $s2 			# Address of target brick
	lb      $s3, 0($s5)   			# Load brick type

   	move    $s6, $s1              		# initialize right loop index

hit_brick__right_loop:
    	blt     $s3, $s4, hit_brick__destroy_right
    	j       hit_brick__left_loop_init

hit_brick__destroy_right:
	la      $s5, bricks
	mul     $s2, $s0, MAX_GRID_WIDTH
	add     $s2, $s2, $s6
	add     $s5, $s5, $s2
	lb      $t4, 0($s5)             
	bne     $t4, $s3, hit_brick__left_loop_init # skip if brick type differs
	sb      $zero, 0($s5)           	# destroy brick
	move    $a0, $s6
	move    $a1, $s0
	jal     register_screen_update  	# update screen

hit_brick__right_loop_incr:
	addi    $s6, $s6, 1            		# increment right loop index
	j       hit_brick__right_loop

hit_brick__left_loop_init:
	sub     $s6, $s1, 1            		# initialize left loop index

hit_brick__left_loop:
	bltz    $s6, hit_brick__destroy       	# check if left boundary exceeded

	la      $s5, bricks
	mul     $s2, $s0, MAX_GRID_WIDTH
	add     $s2, $s2, $s6
	add     $s5, $s5, $s2
	lb      $t4, 0($s5)             
	bne     $t4, $s3, hit_brick__destroy  	# skip if brick type differs
	sb      $zero, 0($s5)           	# destroy brick
	move    $a0, $s6
	move    $a1, $s0
	jal     register_screen_update  	# update screen

	sub     $s6, $s6, 1            		# decrement left loop index
	j       hit_brick__left_loop

hit_brick__destroy:
	la      $t5, bricks_destroyed
	lw      $t6, 0($t5)
	addi    $t6, $t6, 1            		# increment bricks destroyed counter
	sw      $t6, 0($t5)
	rem     $t7, $t6, 10
	bnez    $t7, hit_brick_epilogue
	jal     spawn_new_ball
	beqz    $v0, hit_brick_epilogue
	li      $v0, 4
	la      $a0, str_hit_brick_bonus_ball
	syscall

hit_brick_epilogue:
	pop	$s5
	pop	$s4
	pop	$s3
	pop	$s2
	pop	$s1
	pop	$s0
	pop	$ra
	end
   	jr $ra



################################################################################
# .TEXT <check_ball_paddle_collision>
        .text
check_ball_paddle_collision:
	# Subset:   3
	#
	# Frame:    [$ra, $s1, $s2, $s3, $s4]
	# Uses:     [$t0, $t1, $t2, $t3, $t4, $t5, $t6, $t7, $t8, $t9, $s1, $s2]
	# Clobbers: [$t0, $t1, $t2, $t3, $t4, $t5, $t6, $t7, $t8, $t9, $s1, $s2]
	#
	# Locals:
	#   - $s1: ball_count
	#   - $s2: current_ball_address
	#
	# Structure:
	#   check_ball_paddle_collision
	#   -> [prologue]
	#       -> body
	#          -> ball_paddle_collision_cycle
	#             -> next_ball
	#             -> modify_ball_velocity
	#             -> increment_score
	#   -> [epilogue]

check_ball_paddle_collision__prologue:
	begin
	push	$ra
	push	$s1
	push	$s2
	push	$s3
	push	$s4
	
check_ball_paddle_collision__body:
    	li	$s1, MAX_BALLS                

ball_paddle_collision_cycle:
	blez	$s1, check_ball_paddle_collision__epilogue	# if no balls left, go to epilogue

	la  	$s2, balls			
	sub 	$t0, $s1, 1
	mul 	$t1, $t0, SIZEOF_BALL
	add 	$s2, $s2, $t1             	# s2 points to the current ball

	lb  	$t2, BALL_STATE_OFFSET($s2)
	li  	$t3, BALL_NONE
	beq 	$t2, $t3, check_ball_paddle_collision__next_ball	# if ball is inactive, go to next ball

	lw  	$t4, BALL_Y_OFFSET($s2)    	# load y position of the ball
	li  	$t5, PADDLE_ROW
	bne 	$t4, $t5, check_ball_paddle_collision__next_ball	# if ball is not at paddle row, go to next ball

	lw  	$t6, BALL_DY_OFFSET($s2)  
	bltz	$t6, check_ball_paddle_collision__next_ball	# if ball is moving up, go to next ball

	la  	$t7, paddle_x
	lw  	$t8, 0($t7)               
	lw  	$t9, BALL_X_OFFSET($s2)    
	add 	$t7, $t8, PADDLE_WIDTH
	bge 	$t9, $t7, check_ball_paddle_collision__next_ball# if ball is to the right of the paddle, go to next ball
	blt 	$t9, $t8, check_ball_paddle_collision__next_ball# if ball is to the left of the paddle, go to next ball

	sub 	$t4, $t4, 1               
	sw  	$t4, BALL_Y_OFFSET($s2)

	neg 	$t6, $t6              		# reverse y direction of the ball    
	sw  	$t6, BALL_DY_OFFSET($s2)

	li  	$t3, 72
	div 	$t3, $t3, 2

	move	$t1, $t3
	sw  	$t1, BALL_DX_OFFSET($s2)  

	sub 	$t9, $t9, $t8             
	li  	$t2, 3
	ble 	$t9, $t2, check_ball_paddle_collision__modify_ball_velocity

	sw  	$t1, BALL_DX_OFFSET($s2)
	j 	check_ball_paddle_collision__increment_score

check_ball_paddle_collision__modify_ball_velocity:
 	neg 	$t1, $t1                  
 	sw  	$t1, BALL_DX_OFFSET($s2)

check_ball_paddle_collision__increment_score:
	li 	$t3, BALL_SUPER
	sb 	$t3, BALL_STATE_OFFSET($s2) 	# set ball state to super

	la 	$t4, score
	lw 	$t5, 0($t4)
	addi	$t5, $t5, 2 			# increase score by 2            
	sw 	$t5, 0($t4)

check_ball_paddle_collision__next_ball:
	sub	$s1, $s1, 1			# decrease ball count
	j  	ball_paddle_collision_cycle

check_ball_paddle_collision__epilogue:
   	pop	$s4
   	pop	$s3
   	pop	$s2
   	pop	$s1
   	pop	$ra
   	end
   	jr 	$ra



################################################################################
# .TEXT <move_ball_one_cell>
        .text
move_ball_one_cell:
	# Subset:   3
	#
	# Frame:    [...]   <-- FILL THESE OUT!
	# Uses:     [...]
	# Clobbers: [...]
	#
	# Locals:           <-- FILL THIS OUT!
	#   - ...
	#
	# Structure:        <-- FILL THIS OUT!
	#   move_ball_one_cell
	#   -> [prologue]
	#       -> body
	#   -> [epilogue]

move_ball_one_cell__prologue:

move_ball_one_cell__body:

move_ball_one_cell__epilogue:
	jr	$ra

################################################################################
################################################################################
###                   PROVIDED FUNCTIONS — DO NOT CHANGE                     ###
################################################################################
################################################################################

################################################################################
# .TEXT <run_command>
        .text
run_command:
	# Provided
	#
	# Frame:    [$ra]
	# Uses:     [$ra, $t0, $a0, $v0]
	# Clobbers: [$t0, $a0, $v0]
	#
	# Locals:
	#   - $t0: char command
	#
	# Structure:
	#   run_command
	#   -> [prologue]
	#     -> body
	#       -> cmd_a
	#       -> cmd_d
	#       -> cmd_A
	#       -> cmd_D
	#       -> cmd_dot
	#       -> cmd_semicolon
	#       -> cmd_comma
	#       -> cmd_question_mark
	#       -> cmd_s
	#       -> cmd_h
	#       -> cmd_p
	#       -> cmd_q
	#       -> bad_cmd
	#       -> ret_true
	#   -> [epilogue]

run_command__prologue:
	push	$ra

run_command__body:
	li	$v0, 4						# syscall 4: print_string
	li	$a0, str_run_command_prompt			# " >> "
	syscall							# printf(" >> ");

	li	$v0, 12						# syscall 4: read_character
	syscall							# scanf(" %c",
	move	$t0, $v0					#              &command);

	beq	$t0, 'a', run_command__cmd_a			# if (command == 'a') { ...
	beq	$t0, 'd', run_command__cmd_d			# } else if (command == 'd') { ...
	beq	$t0, 'A', run_command__cmd_A			# } else if (command == 'A') { ...
	beq	$t0, 'D', run_command__cmd_D			# } else if (command == 'D') { ...
	beq	$t0, '.', run_command__cmd_dot			# } else if (command == '.') { ...
	beq	$t0, ';', run_command__cmd_semicolon		# } else if (command == ';') { ...
	beq	$t0, ',', run_command__cmd_comma		# } else if (command == ',') { ...
	beq	$t0, '?', run_command__cmd_question_mark	# } else if (command == '?') { ...
	beq	$t0, 's', run_command__cmd_s			# } else if (command == 's') { ...
	beq	$t0, 'h', run_command__cmd_h			# } else if (command == 'h') { ...
	beq	$t0, 'p', run_command__cmd_p			# } else if (command == 'p') { ...
	beq	$t0, 'q', run_command__cmd_q			# } else if (command == 'q') { ...
	b	run_command__bad_cmd				# } else { ...

run_command__cmd_a:						# if (command == 'a') {
	li	$a0, -1
	jal	move_paddle					#   move_paddle(-1);
	b	run_command__ret_true

run_command__cmd_d:						# } else if (command == 'd') { ...
	li	$a0, 1
	jal	move_paddle					#   move_paddle(1);
	b	run_command__ret_true

run_command__cmd_A:						# } else if (command == 'A') { ...
	li	$a0, -1
	jal	move_paddle					#   move_paddle(-1);
	li	$a0, -1
	jal	move_paddle					#   move_paddle(-1);
	li	$a0, -1
	jal	move_paddle					#   move_paddle(-1);
	b	run_command__ret_true

run_command__cmd_D:						# } else if (command == 'D') { ...
	li	$a0, 1
	jal	move_paddle					#   move_paddle(1);
	li	$a0, 1
	jal	move_paddle					#   move_paddle(1);
	li	$a0, 1
	jal	move_paddle					#   move_paddle(1);
	b	run_command__ret_true

run_command__cmd_dot:						# } else if (command == '.') { ...
	li	$a0, BALL_SIM_STEPS
	jal	move_balls					#   move_balls(BALL_SIM_STEPS);
	b	run_command__ret_true

run_command__cmd_semicolon:					# } else if (command == ';') { ...
	li	$a0, BALL_SIM_STEPS
	mul	$a0, $a0, 3					#   BALL_SIM_STEPS * 3
	jal	move_balls					#   move_balls(BALL_SIM_STEPS * 3);
	b	run_command__ret_true

run_command__cmd_comma:						# } else if (command == ',') { ...
	li	$a0, 1
	jal	move_balls					#   move_balls(1);
	b	run_command__ret_true

run_command__cmd_question_mark:					# } else if (command == '?') { ...
	jal	print_debug_info				#   print_debug_info();
	b	run_command__ret_true

run_command__cmd_s:						# } else if (command == 's') { ...
	jal	print_screen_updates				#   print_screen_updates();
	b	run_command__ret_true

run_command__cmd_h:						# } else if (command == 'h') { ...
	jal	print_welcome					#   print_welcome();
	b	run_command__ret_true

run_command__cmd_p:						# } else if (command == 'p') { ...
	li	$a0, TRUE
	sw	$a0, no_auto_print				#   no_auto_print = 1;
	jal	print_game					#   print_game();
	b	run_command__ret_true

run_command__cmd_q:						# } else if (command == 'q') { ...
	li	$v0, 10						#   syscall 10: exit
	syscall							#   exit(0);

run_command__bad_cmd:						# } else { ...

	li	$v0, 4						#   syscall 4: print_string
	li	$a0, str_run_command_bad_cmd_1			#   "Bad command: '"
	syscall							#   printf("Bad command: '");

	li	$v0, 11						#   syscall 11: print_character
	move	$a0, $t0					#           command
	syscall							#   putchar(       );

	li	$v0, 4						#   syscall 4: print_string
	li	$a0, str_run_command_bad_cmd_2			#   "'. Run `h` for help.\n"
	syscall							#   printf("'. Run `h` for help.\n");

	li	$v0, FALSE
	b	run_command__epilogue				#   return FALSE;

run_command__ret_true:						# }
	li	$v0, TRUE					# return TRUE;

run_command__epilogue:
	pop	$ra
	jr	$ra

################################################################################
# .TEXT <print_debug_info>
        .text
print_debug_info:
	# Provided
	#
	# Frame:    []
	# Uses:     [$v0, $a0, $t0, $t1, $t2, $t3]
	# Clobbers: [$v0, $a0, $t0, $t1, $t2, $t3]
	#
	# Locals:
	#   - $t0: int i, int row
	#   - $t1: struct ball *ball, int col
	#   - $t2: temporary copy of grid_width
	#   - $t3: temporary bricks[row][col] address calculations
	#
	# Structure:
	#   print_debug_info
	#   -> [prologue]
	#     -> body
	#       -> ball_loop_init
	#       -> ball_loop_cond
	#       -> ball_loop_body
	#       -> ball_loop_step
	#       -> row_loop_init
	#       -> row_loop_cond
	#       -> row_loop_body
	#         -> row_loop_init
	#         -> row_loop_cond
	#         -> row_loop_body
	#         -> row_loop_step
	#         -> row_loop_end
	#       -> row_loop_step
	#       -> row_loop_end
	#   -> [epilogue]

print_debug_info__prologue:

print_debug_info__body:
	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_debug_info_1	# "      grid_width = "
	syscall					# printf("      grid_width = ");

	li	$v0, 1				# sycall 1: print_int
	lw	$a0, grid_width			#              grid_width
	syscall					# printf("%d",           );

	li	$v0, 11				# syscall 11: print_character
	li	$a0, '\n'
	syscall					# putchar('\n');


	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_debug_info_2	# "        paddle_x = "
	syscall					# printf("        paddle_x = ");

	li	$v0, 1				# sycall 1: print_int
	lw	$a0, paddle_x			#              paddle_x
	syscall					# printf("%d",         );

	li	$v0, 11				# syscall 11: print_character
	li	$a0, '\n'
	syscall					# putchar('\n');


	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_debug_info_3	# "bricks_destroyed = "
	syscall					# printf("bricks_destroyed = ");

	li	$v0, 1				# sycall 1: print_int
	lw	$a0, bricks_destroyed		#              bricks_destroyed
	syscall					# printf("%d",                 );

	li	$v0, 11				# syscall 11: print_character
	li	$a0, '\n'
	syscall					# putchar('\n');


	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_debug_info_4	# "    total_bricks = "
	syscall					# printf("    total_bricks = ");

	li	$v0, 1				# sycall 1: print_int
	lw	$a0, total_bricks		#              total_bricks
	syscall					# printf("%d",             );

	li	$v0, 11				# syscall 11: print_character
	li	$a0, '\n'
	syscall					# putchar('\n');


	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_debug_info_5	# "           score = "
	syscall					# printf("           score = ");

	li	$v0, 1				# sycall 1: print_int
	lw	$a0, score			#              score
	syscall					# printf("%d",      );

	li	$v0, 11				# syscall 11: print_character
	li	$a0, '\n'
	syscall					# putchar('\n');


	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_debug_info_6	# "     combo_bonus = "
	syscall					# printf("     combo_bonus = ");

	li	$v0, 1				# sycall 1: print_int
	lw	$a0, combo_bonus		#              combo_bonus
	syscall					# printf("%d",            );

	li	$v0, 11				# syscall 11: print_character
	li	$a0, '\n'
	syscall					# putchar('\n');
	syscall					# putchar('\n');


	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_debug_info_7	# "        num_screen_updates = "
	syscall					# printf("        num_screen_updates = ");

	li	$v0, 1				# sycall 1: print_int
	lw	$a0, num_screen_updates		#              num_screen_updates
	syscall					# printf("%d",                   );

	li	$v0, 11				# syscall 11: print_character
	li	$a0, '\n'
	syscall					# putchar('\n');


	li	$v0, 4				# syscall 4: print_string
	li	$a0, str_print_debug_info_8	# "whole_screen_update_needed = "
	syscall					# printf("whole_screen_update_needed = ");

	li	$v0, 1				# sycall 1: print_int
	lw	$a0, whole_screen_update_needed	#              whole_screen_update_needed
	syscall					# printf("%d",                           );

	li	$v0, 11				# syscall 11: print_character
	li	$a0, '\n'
	syscall					# putchar('\n');
	syscall					# putchar('\n');

print_debug_info__ball_loop_init:
	li	$t0, 0				# int i = 0;

print_debug_info__ball_loop_cond:		# while (i < MAX_BALLS) {
	bge	$t0, MAX_BALLS, print_debug_info__ball_loop_end

print_debug_info__ball_loop_body:
	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_9	#   "ball["
	syscall					#   printf("ball[");

	li	$v0, 1				#   sycall 1: print_int
	move	$a0, $t0			#                i
	syscall					#   printf("%d",  );

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_21	#   "]:\n"
	syscall					#   printf("]:\n");

	mul	$t1, $t0, SIZEOF_BALL		#   i * sizeof(struct ball)
	addi	$t1, $t1, balls			#   ball = &balls[i]

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_10	#   "  y: "
	syscall					#   printf("  y: ");

	li	$v0, 1				#   sycall 1: print_int
	lw	$a0, BALL_Y_OFFSET($t1)		#   ball->y
	syscall					#   printf("%d", ball->y);

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_11	#   "  x: "
	syscall					#   printf("  x: ");

	li	$v0, 1				#   sycall 1: print_int
	lw	$a0, BALL_X_OFFSET($t1)		#   ball->x
	syscall					#   printf("%d", ball->x);

	li	$v0, 11				#   syscall 11: print_character
	li	$a0, '\n'
	syscall					#   putchar('\n');

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_12	#   "  x_fraction: "
	syscall					#   printf("  x_fraction: ");

	li	$v0, 1				#   sycall 1: print_int
	lw	$a0, BALL_X_FRAC_OFFSET($t1)	#   ball->x_fraction
	syscall					#   printf("%d", ball->x_fraction);

	li	$v0, 11				#   syscall 11: print_character
	li	$a0, '\n'
	syscall					#   putchar('\n');

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_13	#   "  y_fraction: "
	syscall					#   printf("  y_fraction: ");

	li	$v0, 1				#   sycall 1: print_int
	lw	$a0, BALL_Y_FRAC_OFFSET($t1)	#   ball->y_fraction
	syscall					#   printf("%d", ball->y_fraction);

	li	$v0, 11				#   syscall 11: print_character
	li	$a0, '\n'
	syscall					#   putchar('\n');

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_14	#   "  dy: "
	syscall					#   printf("  dy: ");

	li	$v0, 1				#   sycall 1: print_int
	lw	$a0, BALL_DY_OFFSET($t1)	#   ball->dy
	syscall					#   printf("%d", ball->dy);

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_15	#   "  dx: "
	syscall					#   printf("  dx: ");

	li	$v0, 1				#   sycall 1: print_int
	lw	$a0, BALL_DX_OFFSET($t1)	#   ball->dx
	syscall					#   printf("%d", ball->dx);

	li	$v0, 11				#   syscall 11: print_character
	li	$a0, '\n'
	syscall					#   putchar('\n');

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_16	#   "  state: "
	syscall					#   printf("  state: ");

	li	$v0, 1				#   sycall 1: print_int
	lb	$a0, BALL_STATE_OFFSET($t1)	#   ball->state
	syscall					#   printf("%d", ball->state);

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_17	#   " ("
	syscall					#   printf(" (");

	li	$v0, 11				#   sycall 11: print_character
	lb	$a0, BALL_STATE_OFFSET($t1)	#   ball->state
	syscall					#   printf("%c", ball->state);

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_18	#   ")\n"
	syscall					#   printf(")\n");

print_debug_info__ball_loop_step:
	addi	$t0, $t0, 1			#   i++;
	b	print_debug_info__ball_loop_cond

print_debug_info__ball_loop_end:		# }


print_debug_info__row_loop_init:
	li	$t0, 0				# int row = 0;

print_debug_info__row_loop_cond:		# while (row < GRID_HEIGHT) {
	bge	$t0, GRID_HEIGHT, print_debug_info__row_loop_end

print_debug_info__row_loop_body:
	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_19	#   "\nbricks["
	syscall					#   printf("\nbricks[");

	li	$v0, 1				#   sycall 1: print_int
	move	$a0, $t0			#                i
	syscall					#   printf("%d",  );

	li	$v0, 4				#   syscall 4: print_string
	li	$a0, str_print_debug_info_20	#   "]: "
	syscall					#   printf("]: ");

print_debug_info__col_loop_init:
	li	$t1, 0				#   int col = 0;

print_debug_info__col_loop_cond:		#   while (col < grid_width) {
	lw	$t2, grid_width
	bge	$t1, $t2, print_debug_info__col_loop_end

print_debug_info__col_loop_body:
	mul	$t3, $t0, MAX_GRID_WIDTH	#     row * MAX_GRID_WIDTH
	add	$t3, $t3, $t1			#     row * MAX_GRID_WIDTH + row
	addi	$t3, $t3, bricks		#     &bricks[row][col]

	li	$v0, 1				#     sycall 1: print_int
	lb	$a0, ($t3)			#     bricks[row][col]
	syscall					#     printf("%d", bricks[row][col]);

	li	$v0, 11				#     sycall 11: print_character
	li	$a0, ' '
	syscall					#     printf(" ");

print_debug_info__col_loop_step:
	addi	$t1, $t1, 1			#     row++;
	b	print_debug_info__col_loop_cond

print_debug_info__col_loop_end:			#   }

print_debug_info__row_loop_step:
	addi	$t0, $t0, 1			#   row++;
	b	print_debug_info__row_loop_cond

print_debug_info__row_loop_end:			# }
	li	$v0, 11				#   syscall 11: print_character
	li	$a0, '\n'
	syscall					#   putchar('\n');

print_debug_info__epilogue:
	jr	$ra


################################################################################
# .TEXT <print_screen_updates>
        .text
print_screen_updates:
	# Provided
	#
	# Frame:    [$ra, $s0, $s1, $s2]
	# Uses:     [$ra, $s0, $s1, $s2, $t0, $t1, $t2, $t3, $t4, $v0, $a0]
	# Clobbers: [$t0, $t1, $t2, $t3, $t4, $v0, $a0]
	#
	# Locals:
	#   - $t0: print_cell return value, temporary screen_updates address calculations
	#   - $t1: copy of num_screen_updates
	#   - $t2: copy of whole_screen_update_needed
	#   - $t3: copy of grid_width
	#   - $t4: FALSE/0
	#   - $s0: int row, int i
	#   - $s1: int col, int y
	#   - $s2: int x
	#
	# Structure:
	#   print_screen_updates
	#   -> [prologue]
	#       -> body
	#       -> whole_screen
	#         -> row_loop_init
	#         -> row_loop_cond
	#         -> row_loop_body
	#           -> col_loop_init
	#           -> col_loop_cond
	#           -> col_loop_body
	#           -> col_loop_step
	#           -> col_loop_end
	#         -> row_loop_step
	#         -> row_loop_end
	#       -> not_whole_screen
	#         -> update_loop_init
	#         -> update_loop_cond
	#         -> update_loop_body
	#         -> update_loop_step
	#         -> update_loop_end
	#       -> final_newline
	#   -> [epilogue]

print_screen_updates__prologue:
	push	$ra
	push	$s0
	push	$s1
	push	$s2

print_screen_updates__body:
	li	$v0, 11							# sycall 11: print_character
	li	$a0, '&'
	syscall								# putchar('&');

	li	$v0, 1							#   syscall 1: print_int
	lw	$a0, score						#                score
	syscall								#   printf("%d",      );

	lw	$t2, whole_screen_update_needed

	beqz	$t2, print_screen_updates__not_whole_screen		# if (whole_screen_update_needed) {

print_screen_updates__whole_screen:
print_screen_updates__row_loop_init:
	li	$s0, 0							#   int row = 0;

print_screen_updates__row_loop_cond:
	bge	$s0, GRID_HEIGHT, print_screen_updates__row_loop_end	#   while (row < GRID_HEIGHT) {

print_screen_updates__row_loop_body:
print_screen_updates__col_loop_init:
	li	$s1, 0							#     int col = 0;

print_screen_updates__col_loop_cond:
	lw	$t3, grid_width
	bge	$s1, $t3, print_screen_updates__col_loop_end		#     while (col < grid_width) {

print_screen_updates__col_loop_body:
	move	$a0, $s0						#       row
	move	$a1, $s1						#       col
	jal	print_cell						#       print_cell(row, col);
	move	$t0, $v0

	li	$v0, 11							#       sycall 11: print_character
	li	$a0, ' '
	syscall								#       printf(" ");

	li	$v0, 1							#       sycall 1: print_int
	move	$a0, $s0						#                    row
	syscall								#       printf("%d",    );

	li	$v0, 11							#       sycall 11: print_character
	li	$a0, ' '
	syscall								#       printf(" ");

	li	$v0, 1							#       sycall 1: print_int
	move	$a0, $s1						#                    col
	syscall								#       printf("%d",    );

	li	$v0, 11							#       sycall 11: print_character
	li	$a0, ' '
	syscall								#       printf(" ");

	li	$v0, 1							#       sycall 1: print_int
	move	$a0, $t0						#                    print_cell(...)
	syscall								#       printf("%d",                );

print_screen_updates__col_loop_step:

	addi	$s1, $s1, 1						#       col++;
	b	print_screen_updates__col_loop_cond			#     }

print_screen_updates__col_loop_end:
print_screen_updates__row_loop_step:
	addi	$s0, $s0, 1						#     row++;
	b	print_screen_updates__row_loop_cond			#   }


print_screen_updates__row_loop_end:
	b	print_screen_updates__final_newline			# } else {

print_screen_updates__not_whole_screen:
print_screen_updates__update_loop_init:
	li	$s0, 0							#   int i = 0;

print_screen_updates__update_loop_cond:
	lw	$t1, num_screen_updates
	bge	$s0, $t1, print_screen_updates__update_loop_end		#   while (i < num_screen_updates) {

print_screen_updates__update_loop_body:
	mul	$t0, $s0, SIZEOF_SCREEN_UPDATE				#     i * sizeof(struct screen_update)
	addi	$t0, $t0, screen_updates				#     &screen_updates[i]

	lw	$s1, SCREEN_UPDATE_Y_OFFSET($t0)			#     int y = screen_updates[i].y;
	lw	$s2, SCREEN_UPDATE_X_OFFSET($t0)			#     int x = screen_updates[i].x;

									#     if (y >= GRID_HEIGHT) continue;
	bge	$s1, GRID_HEIGHT, print_screen_updates__update_loop_step

	bltz	$s2, print_screen_updates__update_loop_step		#     if (x < 0) continue;

									#     if (x >= MAX_GRID_WIDTH) continue;
	bge	$s2, MAX_GRID_WIDTH, print_screen_updates__update_loop_step

	move	$a0, $s1						#     y
	move	$a1, $s2						#     x
	jal	print_cell						#     print_cell(y, x);
	move	$t0, $v0

	li	$v0, 11							#     sycall 11: print_character
	li	$a0, ' '
	syscall								#     printf(" ");

	li	$v0, 1							#     sycall 1: print_int
	move	$a0, $s1						#                  y
	syscall								#     printf("%d",  );

	li	$v0, 11							#     sycall 11: print_character
	li	$a0, ' '
	syscall								#     printf(" ");

	li	$v0, 1							#     sycall 1: print_int
	move	$a0, $s2						#                  x
	syscall								#     printf("%d",  );

	li	$v0, 11							#     sycall 11: print_character
	li	$a0, ' '
	syscall								#     printf(" ");

	li	$v0, 1							#     sycall 1: print_int
	move	$a0, $t0						#                  print_cell(...)
	syscall								#     printf("%d",                );

print_screen_updates__update_loop_step:
	addi	$s0, $s0, 1						#     col++;
	b	print_screen_updates__update_loop_cond			#   }

print_screen_updates__update_loop_end:
print_screen_updates__final_newline:					# }
	li	$v0, 11							# syscall 11: print_character
	li	$a0, '\n'
	syscall								# putchar('\n');

	li	$t4, FALSE
	sw	$t4, whole_screen_update_needed				# whole_screen_update_needed = FALSE;

	li	$t4, 0
	sw	$t4, num_screen_updates					# num_screen_updates = 0;

print_screen_updates__epilogue:
	pop	$s2
	pop	$s1
	pop	$s0
	pop	$ra

	jr	$ra
