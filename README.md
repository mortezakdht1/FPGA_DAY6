The task is to simulate a guard moving on a 2D grid:

. empty cell

# obstacle

^ is the guard start position (facing up)

Movement rule (repeated):

If the cell directly in front is # → turn right

Otherwise → move forward one cell

The simulation stops when the guard steps outside the grid.
The output is the number of distinct cells visited (start cell included).

Implementation notes

Grid is stored internally as a small 2D array.

The design keeps (row, col) and direction state.

A visited bitmap marks which cells were seen already.

Each clock cycle:

mark current cell visited (if first time, increment counter)

compute the next cell based on direction

if next cell is out of bounds → done=1

if next cell is # → rotate direction right

else move into the next cell

RTL interface

Inputs:

clk

reset_n (active-low)

start

Outputs:

done

visited_count

Testbench

The testbench applies reset, pulses start, waits for done, and prints the result.

Current demo grid used in RTL:

.....
..^#.
.....


Expected result:

Visited distinct cells = 2

Files

day6_guard_walk.vhd – RTL

tb_day6_guard_walk.vhd – testbench

README.md – this file
