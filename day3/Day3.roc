import "day3_ex.txt" as raw_test : Str
import "day3_input.txt" as raw_input : Str
import ../Grid

test = raw_test.trim()
input = raw_input.trim()

Day3 :: [].{
	answers = || (count_all_squares(input) ?? 0, part2(input))
}

tree = '#'
ground = '.'

count_all_squares = |forest| {
  var $count = 0
  grid = Grid.from_input(forest)
  for y in 0..<grid.len() {
    for x in 0..<grid.get(y)?.len() {
      cell = Grid.get_cell(grid, x, y)?
      if cell == tree {
        $count = $count + count_squares(grid, x, y)
      }
    }
  }
  Ok($count)
}

count_squares = |grid, x, y| {
  var $count = 0
  var $width = 1
  while True {
    right = Grid.get_cell(grid, x + $width, y)
    corner = Grid.get_cell(grid, x + $width, y + $width)
    down = Grid.get_cell(grid, x, y + $width)
    match (right, corner, down) {
        (Ok(r), Ok(c), Ok(d)) => {
          if (r == tree and c == tree and d == tree) {
            $count = $count + 1
          }
        }
        _ => break
    }
    $width = $width + 1
  }
  $count
}

part2 = |_text| 1

expect count_all_squares(test)? == 5
expect count_all_squares(input)? == 303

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
