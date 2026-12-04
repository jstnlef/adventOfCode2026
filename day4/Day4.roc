import "day4_test.txt" as test_raw : Str
import "day4_input.txt" as input_raw : Str

test = test_raw.trim().split_on("\n")
input = input_raw.trim()

Day4 :: [].{
	answers = || (count_instructions(input), part2(input))
}

count_instructions = |barcodes| {
  dbg {barcodes}
  1
}

part2 = |_text| 1

expect {
	x = count_instructions(test)
	dbg (x)
	x == 16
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
