import "day1_ex.txt" as test : Str
import "day1_input.txt" as input : Str
import ../Utils exposing [count]

Day1 :: [].{
	answers = || (part1(input), part2(input))
}

part1 = |text| ids_sorted_by_frequency(text).take_last(3) |> id_hash

part2 = |text| ids_sorted_by_frequency(text).take_first(3) |> id_hash

ids_sorted_by_frequency = |text|
	text.trim().split_on("\n")
		.map(|id| U64.from_str(id) ?? 0)
		|> count
		.to_list()
		.sort_by(|(_, count)| count)
		.map(|(id, _)| id)

id_hash = |ids| ids.fold(1, U64.times)

expect part1(test) == 186276
expect part1(input) == 66505852

expect part2(test) == 193050
expect part2(input) == 192262290
