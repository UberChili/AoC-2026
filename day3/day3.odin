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

part1 :: proc(m: [dynamic]string) -> int {
	squares_count := 0

	// We need a "main" loop that traverses the entire grid, so the following nested loops
	for y in 0 ..< len(m) {
		for ch, x_in in m[y] {
			if ch == '#' {
				// remaining := m[y][x_in + 1:]
				for r_ch, r_ch_in in m[y][x_in + 1:] {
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
	return squares_count
}

part2 :: proc(m: [dynamic]string) -> int {
	squares_count := 0

	for y in 0 ..< len(m) {
		for p1, p1_i in m[y] {
			if p1 == '#' {
				for p2, p2_i in m[y][p1_i + 1:] {
					if p2 == '#' {
						// TODO
					}
				}
			}
		}
	}

	return squares_count + part1(m)
}

main :: proc() {
	filepath := os.args[1]

	m := read_file_and_get_map(filepath)
	defer delete(m)


	fmt.println("Squares:", part1(m))
}
