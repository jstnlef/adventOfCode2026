import "day6_ex.txt" as test_raw : Str
import "day6_input.txt" as input_raw : Str

test = test_raw.trim() |> parse_input

input = input_raw.trim() |> parse_input

Day6 :: [].{
	answers = || (light_in_middle(input), part2(input))
}

expect light_in_middle(test)? == 6
expect light_in_middle(input)? == 827

# expect {
# 	x = part2(test)
# 	dbg (x)
# 	x == 0
# }
# expect {
# 	x = part2(input)
# 	dbg (x)
# 	x == 0
# }

Lights : Dict(Str, Set(Str))

light_in_middle : Lights -> Try(U64, [NotFound, KeyNotFound, ListWasEmpty, OutOfBounds, BadNumStr])
light_in_middle = |light_network| {
	lights = light_network.keys()
	scores = lights.map_try(|light| max_distance(light_network, light))?
	(min_id, _) = scores.fold(scores.first()?, |best, current| {
    (_, best_distance) = best
    (_, distance) = current
    if distance < best_distance { current } else { best }
	})
	Ok(U64.from_str(min_id)?)
}

max_distance = |light_network, initial| {
 	var $queue = [(initial, 0)]
 	var $seen = Set.single(initial)
 	while !$queue.is_empty() {
 		(light, distance) = $queue.first()?
 		$queue = $queue.drop_first(1)
 		for neighbor in light_network.get(light)? {
 			if !$seen.contains(neighbor) {
 				$seen = $seen.insert(neighbor)
 				$queue = $queue.append((neighbor, distance + 1))
 			}
 		}
    if ($queue.is_empty()) {
 		  return Ok((initial, distance))
 		}
 	}
  Err(NotFound)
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
