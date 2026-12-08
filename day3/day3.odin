package main

import "core:fmt"
import "core:os"
import "core:strings"

read_file_and_get_map :: proc(filepath: string) -> [dynamic]string {
	data, err := os.read_entire_file(filepath, context.allocator)
	if err != nil {
		fmt.eprintf("Could not read file: {}\n", err)
		return nil
	}

	m := make([dynamic]string)

	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		append(&m, line)
	}

	return m
}

main :: proc() {
	m := read_file_and_get_map("input.txt")
	defer delete(m)

	squares_count := 0

	// We need a "main" loop that traverses the entire grid, so this couple of nested for's
	for y in 0..< len(m) {
		for ch, x_in in m[y] {
			if ch == '#' {
				// remaining := m[y][x_in + 1:]
				for r_ch, r_ch_in in m[y][x_in+1:] {
					if r_ch == '#' {
						x2 := x_in + 1 + r_ch_in
						distance := x2 - x_in

						// Check both lower corners
						if y + distance < len(m) {
							LL := m[y + distance][x_in]
							LR := m[y + distance][x2]

							if LL == '#' && LR == '#' {
								squares_count += 1
							}
						}
					}
				}
			}
		}
	}
	fmt.println("Squares:", squares_count)
}