import "day3_ex.txt" as raw_test : Str
import "day3_input.txt" as raw_input : Str
import ../Grid

test = raw_test.trim()

input = raw_input.trim()

Day3 :: [].{
	answers = || (count_standard_squares(input) ?? 0, count_rotated_squares(input) ?? 0)
}

tree = '#'
ground = '.'

count_standard_squares = |forest| count_squares(forest, |sy, y| sy == y)
count_rotated_squares = |forest| count_squares(forest, |sy, y| sy >= y)

count_squares = |forest, v_func| {
	var $count = 0
	grid = Grid.from_input(forest)
	trees = Set.from_iter(Grid.iter_cells(grid).keep_if(|(_, _, cell)| cell == tree).map(|(x, y, _)| (x.to_i64_wrap(), y.to_i64_wrap())))
	for (x, y) in trees {
		$count = $count + find_squares(trees, x, y, v_func)?
	}
	Ok($count)
}

find_squares = |trees, x, y, v_func| {
  var $count = 0
	origin_x = x.to_i64_wrap()
	origin_y = y.to_i64_wrap()

	for (sx, sy) in trees {
		if sx > x and v_func(sy, y) {
			(dx, dy) = (sx - origin_x, sy - origin_y)
			(tx, ty) = (sx - dy, sy + dx)
			(fx, fy) = (tx - dx, ty - dy)
			if trees.contains((tx, ty)) and trees.contains((fx, fy)) {
				$count = $count + 1
			}
		}
	}
	Ok($count)
}

expect count_standard_squares(test)? == 5
expect count_standard_squares(input)? == 303

expect count_rotated_squares(test)? == 6
expect count_rotated_squares(input)? == 1147
