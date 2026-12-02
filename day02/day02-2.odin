package main

import "core:os"
import "core:fmt"
import "core:strings"
import "core:strconv"

main :: proc() {
	// this is the hardcoded order of the waypoints
	// since the robot starts at r, independent of the program
	// the order of the furthest waypoint is also hardcoded
	order := "roygbv"
	
	// read input file
	data, err := os.read_entire_file("day02/day02-input.txt", context.allocator)
	if err != nil {
		fmt.println(err)
		return
	}
	defer delete(data, context.allocator)
	program := string(data)

	// create a map to iterate over with the potential max length
	waypoints := strings.repeat(order, len(program))
	
	// build a new programm by "sorting" the waypoints by furthest
	// this will build a new string from how many times a waypoint occurs
	new_prog := ""
	furthest_list := [6]string{"r", "v", "b", "g", "y", "o"}
	for i in furthest_list{
		count := strings.count(program, i)
		substr := strings.repeat(i, count)
		new_prog = strings.concatenate({new_prog, substr})
	}

	// go through each instruction in the program
	pos := 0
	for next in program {
		for current, index in waypoints {
			// skip to the last position
			// very clumsy but odin didn't let me
			// iterate from a slice starting at the index
			if index <= pos {
				continue
			}
			// if the waypoint matches, record position
			// and go to next instruction
			if current == next {
				fmt.println(index - pos)
				pos = index
				break
			}
		}
	}
	fmt.println(new_prog)
	fmt.println(pos)
}
