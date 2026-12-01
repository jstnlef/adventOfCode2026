count = |items| {
	items.fold(Dict.empty(), |dict, item| {
			dict.update(item,|maybe| {
					match maybe {
						Err(_) => Ok(1)
						Ok(n) => Ok(n + 1)
					}
				},
			)
		},
	)
}

import "day1_input.txt" as raw : Str
ids = raw.split_on("\n").drop_last(1).map(|id| U32.from_str(id) ?? 0) |> count()

top3 = ids
	|> Dict.to_list
	|> List.sort_by_reversed(|(_, y)| y)
	|> List.take_first(3)
	|> List.map(|(x, _)| x)

topIds = top3.fold(1, U32.times)
expect topIds == 66505852

lowest3 = ids
	|> Dict.to_list
	|> List.sort_by(|(_, y)| y)
	|> List.take_first(3)
	|> List.map(|(x, _)| x)

lowIds = lowest3.fold(1, U32.times)
expect lowIds == 192262290

main! = |_| {
	echo!("Ids most often seen: ${topIds.to_str()}\n")
	echo!("Ids least often seen: ${lowIds.to_str()}\n")
	Ok({})
}
