import "day_01_input.txt" as input : Str

main! = |_| {
	ids = parse_ids(input) ? |_| {
		crash "expected all input items to be numbers"
	}

	id_count_map : Dict(I32, I32)
	id_count_map = ids.fold(
		Dict.empty(),
		|count_map, id| {
			count_map.update(
				id,
				|maybe_id| match maybe_id {
					Err(Missing) => Ok(0)
					Ok(count) => Ok(count + 1)
				},
			)
		},
	)

	sorted_ids = id_count_map.to_list().sort_with(
		|id_a, id_b| id_b.1.order_relative_to(id_a.1),
	).map(|id| id.0)

	part_1 = sorted_ids.split_at(3).before.fold(1, |product, id| product * id)

	dbg part_1

	part_2 = sorted_ids.split_at(sorted_ids.len() - 3).others.fold(1, |product, id| product * id)

	dbg part_2

	Ok({})
}

parse_ids : Str -> Try(List(I32), [BadNumStr])
parse_ids = |raw_ids| {
	raw_ids
		.trim()
		.split_on("\n")
		.map_try(I32.from_str)
}
