import "day_03_input.txt" as input : List(U8)

main! = |_| {
	map = parse_map(input) ? |error| crash Str.inspect(error)

	part_1 = map.positions.fold_with_index(
		0.U16,
		|count, position, index| match position {
			Ground => count
			Tree => {
				map.positions.sublist({
					start: index + 1,
					len: (map.width - 1) - index % map.width,
				}).fold_with_index(
					[],
					|indices, sub_position, sub_index| if sub_position == Tree {
						indices.append(sub_index)
					} else {
						indices
					},
				).fold(
					count,
					|current_count, sub_index| {
						square_width = sub_index + 1
						height_offset = square_width * map.width
						bottom_left_position = map.positions.get(index + height_offset) ?? Ground
						bottom_right_position = map.positions.get(index + square_width + height_offset) ?? Ground

						if bottom_left_position == Ground or bottom_right_position == Ground {
							current_count
						} else {
							current_count + 1
						}
					},
				)
			}
		},
	)

	dbg part_1

	Ok({})
}

Map : {
	positions : List([Tree, Ground]),
	width : U64,
}

is_newline : U8 -> Bool
is_newline = |byte| byte == '\n'

parse_map : List(U8) -> Try(Map, [BadData])
parse_map = |raw_map| {
	width = raw_map.find_first_index(is_newline).map_err(|_| BadData)?

	positions = raw_map.drop_if(is_newline).map_try(
		|byte| match byte {
			'#' => Ok(Tree)
			'.' => Ok(Ground)
			_ => Err(BadData)
		},
	)?

	Ok({
		width,
		positions,
	})
}
