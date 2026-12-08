package main

import "core:fmt"
import "core:slice"
import "core:math"
import "core:strings"

part1 :: proc(program: string, waypoints: string) {
	distances: [dynamic]int
	defer delete(distances)

	pos := 0
	for i in program { 
		d: int = 0

		d += 1
		pos = (pos + 1) % len(waypoints)

		for u8(i) != waypoints[pos] {
			pos = (pos + 1) % len(waypoints)
			d += 1
		}
		append(&distances, d)
	}

	fmt.println("Result:", math.sum(distances[:]))
}

part2 :: proc(program: string, waypoints: string) {
	// 1. Copy slice to something we can modify or rearrange
	new_program: []u8 = slice.clone(transmute([]u8)program[:], context.temp_allocator)
	// 2. Sort the copy with slice.sort_by and ordered()
	slice.sort_by(new_program[:], ordered)
	// 3. Walk it with part1 code. (Turn the sorted bytes back into a string with transmute(string))
	sorted_program := transmute(string)new_program[:]

	part1(sorted_program, waypoints)
}

ordered :: proc(a, b: u8) -> bool {
	order :: "rvbgyo"
	return strings.index_byte(order, a) < strings.index_byte(order, b)
}

main :: proc() {
	// Storing as plain strings, not much point of pasting them in separate text files for this exercise
	waypoints := "roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv"
	program: string = "yrrvrrrrggrrvogvryryvrgryvyoroyrvrygrrooyggvgrgygooyrrgryoryovryryrrrrrggoryoryryrrvvrrogrryrrvrrrrogvgogrgrggyyyoryrrrvroyoyogvrrrrovgogyyrryorovovyrvovroryroyryryvrrvrrryvoyrgyyyrorgyvrogrvrgrvyvyvryrgyvrrygyryvgvvryyvyyvgrgogoryryrvgrogryrogorgrrrrrgoyvryvrororgvrooryrgyyvvooyyvorvrroovoggyyyvrvvyvyrrgrrgrvrvvyyyryygygrrgvrorryvrryyyrrooovgvggroryorgrrogryrvryoggvorgvyyryyygoorvooryorgryrryvrogyorrryvgvrvvyyryyygvyvoorrgvrgyyryryyrvorovryryvrrvryrryrggryvryorvrvoyogggovyvyrrryrggyyryygvvyoyorgyvrvvyrggygrrvygrggryyoyygvoyyorryrrggovoryorvgyggyyvororgoyrgyrgovoryvrorrryoygryggorvrroygyorrvrvyrgyyryygggyyryovrgryryrgorygrrygyvvogyvrgvyrgrvyyogrggrovrovrrryrvrgyrrrgrgrvryorgyyrvyyyorvogrryvvryyovogvogggogyoyryryvrgryygrrovvyrogoggrovovryvvyrygvgoogggyovyvrryogrrovroyrgyggggyryyryygvyroyrrrggryvgvyyggyvrrovyvvgyrgrvgrogvryyvvryyoryggvyroggygrgvygorvgryrrgrgrorrvoovyyoyvrrvyyoryrogroggoyyorryroyor"

	part1_example_program: string = "obbvb"
	part2_example_program: string = "rybryb"

	// part1(program, waypoints)

	part2(program, waypoints)
}
