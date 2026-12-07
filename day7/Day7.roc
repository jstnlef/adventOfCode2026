import "day7_ex.txt" as test_raw : Str
import "day7_input.txt" as input_raw : Str

test = parse(test_raw.trim())
input = parse(input_raw.trim())

Day7 :: [].{
	answers = || (find_shovel(input), part2(input))
}

Instruction := [
  Location(I64, I64),
  Relative(Str, I64, I64),
  Between(Str, Str)
]

expect find_shovel(test) == (10185, 13797)
expect find_shovel(input) == (18360, 14915)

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

find_shovel : Dict(Str, Instruction) -> (I64, I64)
find_shovel = |instructions| find_location(instructions, "SHOVEL")

find_location : Dict(Str, Instruction), Str -> (I64, I64)
find_location = |instructions, location| {
  resolve : Str -> (I64, I64)
  resolve = |name| {
    instruction = instructions.get(name) ?? crash "Missing Instruction"
    match instruction {
      Location(x, y) => (x, y)
      Relative(rn, dx, dy) => {
        (x, y) = resolve(rn)
        (x + dx, y + dy)
      }
      Between(first, second) => {
        (x1, y1) = resolve(first)
        (x2, y2) = resolve(second)
        ((x2 + x1) / 2, (y2 + y1) / 2)
      }
    }
  }

  resolve(location)
}

parse : Str -> Dict(Str, Instruction)
parse = |text| {
  parse_coordinates = |coordinates| match coordinates.split_on(",") {
    [x, y] => (
      I64.from_str(x) ?? crash "Invalid coordinate: ${x}",
      I64.from_str(y) ?? crash "Invalid coordinate: ${y}",
    )
    _ => crash "Expected two coordinates: ${coordinates}"
  }

  text.split_on("\n").map(|line| match line.trim().split_on(" ") {
    [name, "is", "at", coordinates] => {
      (x, y) = parse_coordinates(coordinates)
      (name, Location(x, y))
    }
    [name, "is", offsets, "from", reference] => {
      (dx, dy) = parse_coordinates(offsets)
      (name, Relative(reference, dx, dy))
    }
    [name, "is", "between", first, "and", second] => (name, Between(first, second))
    _ => crash "Invalid instruction: ${line}"
  }) |> Dict.from_list
}

part2 = |_text| 1
