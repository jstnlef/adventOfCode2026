import "day3_ex.txt" as raw_test : Str
import "day3_input.txt" as raw_input : Str
import ../Grid

test = raw_test.trim()
input = raw_input.trim()

Day3 :: [].{
  answers = || (count_all_squares(input, count_squares) ?? 0, count_all_squares(input, count_rotated_squares) ?? 0)
}

tree = '#'
ground = '.'

count_all_squares = |forest, find_squares| {
  var $count = 0
  grid = Grid.from_input(forest)
  for y in 0..<grid.len() {
    for x in 0..<grid.get(y)?.len() {
      cell = Grid.get_cell(grid, x, y)?
      if cell == tree {
        $count = $count + find_squares(grid, x, y)?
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
  Ok($count)
}

count_rotated_squares = |grid, x, y| {
  var $count = 0
  origin_x = x.to_i64_wrap()
  origin_y = y.to_i64_wrap()
  height = grid.len().to_i64_wrap()
  width = grid.get(y)?.len().to_i64_wrap()
  for dy in 0..<height {
    for dx in 1..<width {
      (sx, sy) = (origin_x + dx, origin_y + dy)
      second_corner = Grid.get_cell_signed(grid, sx, sy)
      (tx, ty) = (sx - dy, sy + dx)
      third_corner = Grid.get_cell_signed(grid, tx, ty)
      (fx, fy) = (tx - dx, ty - dy)
      fourth_corner = Grid.get_cell_signed(grid, fx, fy)
      match (second_corner, third_corner, fourth_corner) {
        (Ok(r), Ok(c), Ok(d)) => {
          if (r == tree and c == tree and d == tree) {
            $count = $count + 1
          }
        }
        _ => {}
      }
    }
  }
  Ok($count)
}

part2 = |_text| 1

expect count_all_squares(test, count_squares)? == 5
expect count_all_squares(input, count_squares)? == 303

expect {
	x = count_all_squares(test, count_rotated_squares)?
	dbg (x)
	x == 6
}
expect {
	x = count_all_squares(input, count_rotated_squares)?
	dbg (x)
	x == 0
}
