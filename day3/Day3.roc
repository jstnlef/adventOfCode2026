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
	trees = Set.from_iter(Grid.iter_cells(grid).keep_if(|(_, _, cell)| cell == tree).map(|(x, y, _)| (x.to_i64_wrap(), y.to_i64_wrap())))
	for (x, y) in trees {
		$count = $count + find_squares(grid, trees, x, y)?
	}
	Ok($count)
}

count_squares = |grid, _, x, y| {
	var $count = 0
	var $width = 1
	ox = x.to_u64_wrap()
	oy = y.to_u64_wrap()
	while True {
		right = Grid.get_cell(grid, ox + $width, oy)
		corner = Grid.get_cell(grid, ox + $width, oy + $width)
		down = Grid.get_cell(grid, ox, oy + $width)
		match (right, corner, down) {
			(Ok(r), Ok(c), Ok(d)) => {
				if r == tree and c == tree and d == tree {
					$count = $count + 1
				}
			}
			_ => break
		}
		$width = $width + 1
	}
	Ok($count)
}

count_rotated_squares = |_, trees, x, y| {
	var $count = 0
	origin_x = x.to_i64_wrap()
	origin_y = y.to_i64_wrap()

	for (sx, sy) in trees {
		if sx > x and sy >= y {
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

expect count_all_squares(test, count_squares)? == 5
expect count_all_squares(input, count_squares)? == 303

expect count_all_squares(test, count_rotated_squares)? == 6
expect count_all_squares(input, count_rotated_squares)? == 1147
