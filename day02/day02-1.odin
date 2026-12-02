package main

import "core:os"
import "core:fmt"
import "core:strings"

main :: proc() {
	// hardcoded order of waypoints
	order := "roygbv"
	
	// read the input file, path is from repo root
	data, err := os.read_entire_file("day02/day02-input.txt", context.allocator)
	if err != nil {
		fmt.println(err)
		return
	}
	defer delete(data, context.allocator)
	program := string(data)

	// create a map to iterate over with the potential max length
	waypoints := strings.repeat(order, len(program))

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
	fmt.println(waypoints)
	fmt.println(pos)
}
