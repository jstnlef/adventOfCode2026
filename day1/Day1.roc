import "day1_ex.txt" as test : Str
import "day1_input.txt" as input : Str
import ../Utils exposing [count]

Day1 :: [].{
	ids_sorted_by_frequency = |text|
		text
			.trim()
			.split_on("\n")
			.map(|id| U64.from_str(id) ?? 0)
			->count()
			.to_list()
			.sort_by(|(_, n)| n)
			.map(|(id, _)| id)

	part1 = |text| ids_sorted_by_frequency(text).take_last(3).fold(1, U64.times)
	part2 = |text| ids_sorted_by_frequency(text).take_first(3).fold(1, U64.times)

	answers = || (part1(input), part2(input))
}

expect Day1.part1(test) == 186276
expect Day1.part1(input) == 66505852
expect Day1.part2(test) == 193050
expect Day1.part2(input) == 192262290
