import "day_02_input.txt" as input : Str

main! = |_| {
	instructions = parse_instructions(input) ? |error| crash Str.inspect(error)

	part_1 = calculate_distance(instructions)

	dbg part_1

	sorted_instructions = sort_instructions_for_max_distance(instructions)

	part_2 = calculate_distance(sorted_instructions)

	dbg part_2

	Ok({})
}

cycle_size : U16
cycle_size = 6

parse_instructions : Str -> Try(List(U16), [UnknownInstruction(Str)])
parse_instructions = |raw_instructions|
	raw_instructions.trim().to_utf8().map_try(
		|byte| match byte {
			'r' => Ok(0)
			'o' => Ok(1)
			'y' => Ok(2)
			'g' => Ok(3)
			'b' => Ok(4)
			'v' => Ok(5)
			unknown => Err(UnknownInstruction(Str.from_utf8_lossy([unknown])))
		},
	)

calculate_distance : List(U16) -> U16
calculate_distance = |instructions|
	instructions.fold(
		0,
		|distance, instruction| {
			waypoint = distance % cycle_size
			increment = if instruction > waypoint {
				instruction - waypoint
			} else {
				cycle_size - (waypoint - instruction)
			}

			distance + increment
		},
	)

sort_instructions_for_max_distance : List(U16) -> List(U16)
sort_instructions_for_max_distance = |instructions|
	instructions.sort_with(
		|instruction_a, instruction_b| if instruction_a == 0 or instruction_b == 0 {
			instruction_a.order_relative_to(instruction_b)
		} else {
			instruction_b.order_relative_to(instruction_a)
		},
	)
