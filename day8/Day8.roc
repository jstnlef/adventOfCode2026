import "day8_ex.txt" as test_raw : Str
import "day8_input.txt" as input_raw : Str

test = test_raw.trim() |> parse

input = input_raw.trim() |> parse

parse = |text| match text {
	"Seed: ${seed}\nPassword start: ${start}\nPassword length: ${length}" => {
		(seed, U64.from_str(start) ?? crash "Unexpected input", U64.from_str(length) ?? crash "Unexpected input")
	}
	_ => crash "Unexpected input"
}

Day8 :: [].{
	answers = || (find_password(input), part2(input))
}

expect {
	x = find_password(test)
	dbg (x)
	x == "dceacbed"
}

find_password = |(seed, start, length)| {
	dbg { seed, start, length }
	""
}

# expect {
# 	x = part1(input)
# 	dbg (x)
# 	x == 0
# }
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

part2 = |_text| 1
