import "day4_ex.txt" as test : Str
import "day4_input.txt" as input : Str

Day2 :: [].{
	answers = || (part1(input), part2(input))
}

waypoints = "roygbv"

part1 = |_text| 1

part2 = |_text| 1

expect {
	x = part1(test)
	dbg (x)
	x == 0
}
expect {
	x = part1(input)
	dbg (x)
	x == 0
}

expect {
	x = part2(test)
	dbg (x)
	x == 0
}
expect {
	x = part2(input)
	dbg (x)
	x == 0
}
