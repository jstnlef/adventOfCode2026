import "day2_input.txt" as input : Str
import ../Utils exposing [count]

real_program = input.trim()

Day2 :: [].{
	answers = || (distance(real_program) ?? 0, longest_distance(real_program) ?? 0)
}

waypoints = "roygbv".to_utf8()

distance = |program| distance_bytes(program.to_utf8())

distance_bytes = |program| {
	result = program.fold_try(
		{ current_i: 0, total: 0 },
		|state, command| {
			target_i = find_waypoint(command, waypoints)?
			dist = if target_i > state.current_i {
				target_i - state.current_i
			} else {
				waypoints.len() - state.current_i + target_i
			}

			Ok({ current_i: target_i, total: state.total + dist })
		},
	)?

	Ok(result.total)
}

find_waypoint = |waypoint, wps| wps.find_first_index(|wp| wp == waypoint)

longest = waypoints.take_first(1).concat(waypoints.drop_first(1).rev())

longest_distance = |program| {
	sorted = program.to_utf8().sort_by(|wp| find_waypoint(wp, longest) ?? 0)
	distance_bytes(sorted)
}

expect distance("obbvb")? == 16
expect distance("roygbv")? == 11
expect distance("vbgyor")? == 30
expect distance("vvvvvv")? == 35
expect distance(real_program)? == 3384

expect longest_distance("rybryb")? == 32
expect longest_distance("vrvbvg")? == 33
expect longest_distance("groovyyoyo")? == 55
expect longest_distance("roygbvroygbvroygbv")? == 103
expect longest_distance(real_program)? == 5587
