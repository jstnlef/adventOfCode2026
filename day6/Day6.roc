import "day6_ex.txt" as test_raw : Str
import "day6_input.txt" as input_raw : Str

test = test_raw.trim() |> parse_input

input = input_raw.trim() |> parse_input
input_guides = [(47,30), (29,59), (56,35)]
Day6 :: [].{
  answers = || (light_in_middle(input), find_coordinates(input, input_guides, "2026"))
}

expect light_in_middle(test)? == 6
expect light_in_middle(input)? == 827

expect {
	x = find_coordinates(test, [(11,20), (10,22), (12,20)], "7")
	dbg (x)
	x == (12, 22)
}

# expect {
# 	x = find_coordinates(input, input_guides, "2026")
# 	dbg (x)
# 	x == (0, 0)
# }

Lights : Dict(Str, Set(Str))

find_coordinates = |light_network, guides, light_to_find| {
  (0, 0)
}

light_in_middle : Lights -> Try(U64, [NotFound, KeyNotFound, ListWasEmpty, OutOfBounds, BadNumStr])
light_in_middle = |light_network| {
  corners = light_network.keep_if(|(_, v)| v.len() == 2).keys()
  expect { corners.len() == 4 }
  var $queue = corners.map(|corner| (corner, 0))
 	var $seen = Set.from_list(corners)
  var $middle = corners.get(0)?
 	while !$queue.is_empty() {
 		(light, distance) = $queue.first()?
 		$queue = $queue.drop_first(1)
    $middle = light
 		for neighbor in light_network.get(light)? {
 			if !$seen.contains(neighbor) {
 				$seen = $seen.insert(neighbor)
 				$queue = $queue.append((neighbor, distance + 1))
 			}
 		}
 	}
	Ok(U64.from_str($middle)?)
}

parse_input : Str -> Lights
parse_input = |text| {
	parse_line = |line| match line.split_on("-") {
		[light, listed] => (light, Set.from_list(listed.split_on(",")))
		_ => crash "Unexpected input format"
	}

	var $light_network = Dict.from_list(text.split_on("\n").map(parse_line))
	for (light, neighbors) in $light_network {
		for neighbor in neighbors {
			reverse_neighbors = $light_network.get(neighbor) ?? Set.empty()
			$light_network = $light_network.insert(neighbor, reverse_neighbors.insert(light))
		}
	}
	$light_network
}

part2 = |_text| 1
