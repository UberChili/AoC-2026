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

	for r1 in 0 ..< len(m) {
		for c1 in 0 ..< len(m[r1]) {
			if m[r1][c1] != '#' do continue
			// P1 = (r1, c1)

			for r2 in 0 ..< len(m) {
				for c2 in 0 ..< len(m[r2]) {
					if m[r2][c2] != '#' do continue
					if r1 == r2 && c1 == c2 do continue // Same #, skip
					// P2 = (r2, c2)

					rows_down := r2 - r1
					cols_down := c2 - c1

					// TODO
					// turn it, find the other two corners
					// check they're inside the grid and both '#'
				}
			}

		}
	}

	// Add this count to the normal count of rect aligned squares from part 1
	return squares_count + part1(m)
}

main :: proc() {
	filepath := os.args[1]

	m := read_file_and_get_map(filepath)
	defer delete(m)


	fmt.println("Squares:", part1(m))
}
