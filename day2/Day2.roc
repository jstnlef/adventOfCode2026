import "day2_ex.txt" as test : Str
import "day2_input.txt" as input : Str

Day2 :: [].{
  part1 = |_text| 0
  part2 = |_text| 0
  answers = || (part1(input), part2(input))
}

expect 1 == 0
