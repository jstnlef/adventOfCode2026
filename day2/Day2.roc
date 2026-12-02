import "day2_input.txt" as input : Str

Day2 :: [].{
	answers = || (distance(input.trim()), part2(input.trim()))
}

waypoints = "roygbv".to_utf8()
find_waypoint = |waypoint| {
  waypoints.find_first_index(|x| waypoint == x) ?? 0
}

distance : Str -> U64
distance = |program| {
  commands = program.to_utf8()
  var $current = 'r'
  var $distance = 0
  for command in commands {
    current_i = find_waypoint($current)
    target_i = find_waypoint(command)
    step = if target_i <= current_i {
      waypoints.len() - U64.abs_diff(target_i, current_i)
    } else {
      target_i - current_i
    }

    $distance = $distance + step
    $current = command
  }
  $distance
}

part2 = |_text| 1

expect distance("obbvb") == 16
expect distance("roygbv") == 11
expect distance("vbgyor") == 30
expect distance("vvvvvv") == 35
expect distance(input.trim()) == 3384

# expect {
# 	x = part2(test)
# 	dbg (x)
# 	x == 0
# }
expect {
	x = part2(input.trim())
	dbg (x)
	x == 0
}
