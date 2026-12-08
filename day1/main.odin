package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

read_file :: proc(filepath: string) -> [dynamic]string {
	data, err := os.read_entire_file_from_path(filepath, context.allocator)
	if err != nil {
		// could not read file
		return nil
	}

	it := string(data)
	lines := [dynamic]string{}
	for line in strings.split_lines_iterator(&it) {
		// process line
		append(&lines, line)
	}
	return lines
}


// Choosing to not handle memory as this is a short-lived program
// We need to make sure we understand what we're doing about memory on
// a real project, though! Note to self for the future!
main :: proc() {
	fmt.println("Hello AoC!")

	m := make(map[string]int)
	defer delete(m)

	lines := read_file("input.txt")
	defer delete(lines)

	if lines == nil {
		fmt.println("Could not read file. Wrong filepath?")
		return
	}

	// Go line by line, counting occurences and storing them in the map
	for line in lines {
		if line in m {
			m[line] += 1
		} else {
			m[line] = 1
		}
	}

	// // print numbers stored at this point (not figuring out the largest yet)
	// for i, el in m {
	// 	fmt.printfln("{}: {}", i, el)
	// }

	// Get the three largest
	three_largest: [3]int

	for i := 0; i < 3; i += 1 {
		best_val := 0
		curr_best_key: string = ""
		for k, v in m {
			if v >= best_val {
				best_val = v
				curr_best_key = k
			}
		}
		// three_largest[i] = curr_best_key
		n, ok := strconv.parse_int(curr_best_key)
		if !ok {
			fmt.eprintln("Error when parsing string: ", curr_best_key)
		}
		three_largest[i] = n
		delete_key(&m, curr_best_key)
	}

	// fmt.println("Printing the three results:")
	result: int = 1
	for i := 0; i < 3; i += 1 {
		fmt.printfln("{}", three_largest[i])
		result *= three_largest[i]
	}

	fmt.println("Result: ", result)
}
