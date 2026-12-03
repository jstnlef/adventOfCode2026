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
}
