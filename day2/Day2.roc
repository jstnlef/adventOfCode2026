import "day2_input.txt" as input : Str
import ../Utils exposing [count]

real_program = input.trim()

Day2 :: [].{
	answers = || (distance(real_program) ?? 0, longest_distance(real_program) ?? 0)
}

waypoints = "roygbv".to_utf8()

find_waypoint = |waypoint, wps| {
	wps.find_first_index(|x| waypoint == x)
}

distance : Str -> Try(U64, [NotFound])
distance = |program| {
	commands = program.to_utf8()
	var $current = 'r'
	var $distance = 0
	for command in commands {
		current_i = find_waypoint($current, waypoints)?
		target_i = find_waypoint(command, waypoints)?
		step = if target_i <= current_i {
			waypoints.len() - U64.abs_diff(target_i, current_i)
		} else {
			target_i - current_i
		}

		$distance = $distance + step
		$current = command
	}
	Ok($distance)
}

longest = "rvbgyo".to_utf8()

longest_distance = |program| {
	sorted = program.to_utf8().sort_by(|wp| find_waypoint(wp, longest) ?? 0)
	distance(Str.from_utf8(sorted)?)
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
