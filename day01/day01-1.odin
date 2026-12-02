package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"
import "core:sort"

main :: proc() {
	res := 0
	most_common : [dynamic]string
	most_common_num : [dynamic]int
	mapping := make(map[string]int)
	defer delete(mapping)
	list := [dynamic]string{}

	data, err := os.read_entire_file("day01/day01-input.txt", context.allocator)
	if err != nil {
		fmt.println(err)
		return
	}
	defer delete(data, context.allocator)

	nums := string(data)
	for line in strings.split_lines_iterator(&nums) {
		ok := line in mapping
		if ok {
			mapping[line] += 1
		} else {
			mapping[line] = 1
		}
	}

	counts : [dynamic]int
	for key in mapping {
		append(&counts, mapping[key])
	}
	sort.quick_sort(counts[:])
	most_counts := counts[len(counts) - 3:]

	found := false
	for count in most_counts {
		found = false
		for key in mapping {
			if mapping[key] == count {
				dup := false
				for i in most_common {
					if i == key {
						dup = true
						break
					}
				}
				if dup == false {
					append(&most_common, key)
				}
			}
		}
	}
	fmt.println(most_common)

	for i in most_common {
		num, ok := strconv.parse_int(i)
		if ok == false {
			fmt.println(i)
			return
		}
		append(&most_common_num, num)
	}

	fmt.println(most_common_num[0] * most_common_num[1] * most_common_num[2])
}
