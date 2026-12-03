Grid :: [].{
  from_input : Str -> List(List(U8))
  from_input = |input| input.split_on("\n").map(|row| row.to_utf8())

  get_cell_signed = |grid, sx, sy| {
    match (sx.to_u64_try(), sy.to_u64_try()) {
      (Ok(x), Ok(y)) => get_cell(grid, x, y)
      _ => Err(OutOfBounds)
    }
  }

  get_cell = |grid, x, y| {
    grid.get(y)?.get(x)
  }

  iter_cells = |grid| {
    Iter.custom((0.U64, 0.U64), Err(Unknown), |(x, y)| {
      var $x = x
      var $y = y
      while $y < grid.len() {
        match get_cell(grid, $x, $y) {
          Ok(cell) => return Ok((($x, $y, cell), ($x + 1, $y)))
          Err(OutOfBounds) => {
            $x = 0
            $y = $y + 1
          }
        }
      }
      Err(NoMore)
    })
  }
}

expect Grid.iter_cells([[1.U8, 2], [], [3]]).collect() == [(0, 0, 1), (1, 0, 2), (0, 2, 3)]
