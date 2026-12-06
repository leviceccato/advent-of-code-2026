import "day_03_input.txt" as input : List(U8)

main! = |_| {
	map = parse_map(input) ? |error| crash Str.inspect(error)

	part_1 = map.tree_indices.fold(
		0.U16,
		|count, tree_index| {
			corner_candidates = map.tree_indices.fold_until(
				[],
				|candidates, sub_tree_index| if sub_tree_index <= tree_index {
					Continue(candidates)
				} else if (sub_tree_index - ((tree_index / map.width) * map.width)) < map.width {
					Continue(candidates.append(sub_tree_index))
				} else {
					Break(candidates)
				},
			)

			corner_candidates.fold(
				count,
				|current_count, candidate_index| {
					square_width = candidate_index - tree_index
					height_offset = square_width * map.width
					has_bottom_left_position = map.tree_indices.contains(tree_index + height_offset)
					has_bottom_right_position = map.tree_indices.contains(tree_index + square_width + height_offset)

					if has_bottom_left_position and has_bottom_right_position {
						current_count + 1
					} else {
						current_count
					}
				},
			)
		},
	)

	dbg part_1

	Ok({})
}

Map : {
	tree_indices : Set(U64),
	width : U64,
}

is_newline : U8 -> Bool
is_newline = |byte| byte == '\n'

parse_map : List(U8) -> Try(Map, [BadData])
parse_map = |raw_map| {
	width = raw_map
		.find_first_index(is_newline)
		.map_err(|_| BadData)?

	positions = raw_map
		.drop_if(is_newline)
		.map_try(
			|byte| match byte {
				'#' => Ok(Tree)
				'.' => Ok(Ground)
				_ => Err(BadData)
			},
		)?

	tree_indices = positions
		.map_with_index(|position, index| (position, index))
		.keep_if(|position_and_index| position_and_index.0 == Tree)
		.map(|position_and_index| position_and_index.1)

	Ok({
		width,
		tree_indices: Set.from_list(tree_indices),
	})
}
