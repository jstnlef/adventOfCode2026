import "day1_ex.txt" as test : Str
import "day1_input.txt" as input : Str
import Utils exposing [count]

ids_sorted_by_frequency = |text|
  text.trim().split_on("\n").map(|id| U32.from_str(id) ?? 0)
	|> count()
	|> Dict.to_list
	|> List.sort_by(|(_, n)| n)
	|> List.map(|(id, _)| id)

top_ids_hash = |text| ids_sorted_by_frequency(text).take_last(3).fold(1, U32.times)
expect top_ids_hash(test) == 186276
expect top_ids_hash(input) == 66505852

least_ids_hash = |text| ids_sorted_by_frequency(text).take_first(3).fold(1, U32.times)
expect least_ids_hash(test) == 193050
expect least_ids_hash(input) == 192262290

main! = |_| {
	echo!("Most often ids hash: ${top_ids_hash(input).to_str()}\n")
	echo!("Least often ids hash: ${least_ids_hash(input).to_str()}\n")
	Ok({})
}
