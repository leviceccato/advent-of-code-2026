import "day_02_input.txt" as input : Str

main! = |_| {
	instructions = parse_instructions(input) ? |error| crash Str.inspect(error)

	part_1 : U16
	part_1 = instructions.fold(
		0,
		|distance, instruction| {
			waypoint = distance % cycle_size
			increment = match waypoint.order_relative_to(instruction) {
				After => cycle_size - (waypoint - instruction)
				Same => cycle_size
				Before => instruction - waypoint
			}

			dbg (distance, waypoint, instruction, waypoint.order_relative_to(instruction), increment)

			distance + increment
		},
	)

	dbg part_1

	Ok({})
}

cycle_size : U16
cycle_size = 6

parse_instructions : Str -> Try(List(U16), [UnknownInstruction(Str)])
parse_instructions = |raw_instructions| {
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
}
