package main

import "core:os"
import "core:fmt"
import "core:strings"

main :: proc() {
	counter := 0

	// read the input file, path is from repo root
	data, err := os.read_entire_file("day03/day03-input.txt", context.allocator)
	if err != nil {
		fmt.println(err)
		return
	}
	defer delete(data, context.allocator)
	input_string := string(data)

	// process input into 2d array
	lines := strings.split_lines(input_string)
	row_len := len(lines[0])
	col_len := len(lines) - 1
	lines = lines[:col_len] // cut empty line at the end

	for y in 0..<col_len {
		for x in 0..<row_len {
			tree_1 := lines[y][x]
			tree_2, tree_3, tree_4: u8
			// iterate over 2d array until we find the first tree
			if tree_1 == '#' {
				// from the first tree, check everything to the right and bottom
				for new_y in y..<col_len {
					for new_x in x+1..<row_len {
						tree_2 = lines[new_y][new_x]
						diff_x := new_x - x
						diff_y := new_y - y
						// out of bounds checks
						if (y+diff_x >= col_len) || (x-diff_y < 0) || (y+diff_x+diff_y >= col_len) {
							continue
						}
						// found a second tree in the right quadrant
						if tree_2 == '#' {
							/* Debug prints
							fmt.println("up_left:", y, x)
							fmt.println("up_right:", new_y, new_x)
							fmt.println("down_left:", y+diff_x, x-diff_y)
							fmt.println("down_right:", y+diff_x+diff_y, x-diff_y+diff_x)
							*/
							// use the diff between trees 1 and 2 to calculate the
							// potential positions of 3 and 4
							tree_3 = lines[y+diff_x][x-diff_y]
							tree_4 = lines[y+diff_x+diff_y][x-diff_y+diff_x]
							if (tree_3 == '#') && (tree_4 == '#') {
								counter += 1
							}
						}
					}
				}
			}
		}
	}
	fmt.println(counter)

}
