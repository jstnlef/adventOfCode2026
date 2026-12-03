Grid :: [].{
  from_input : Str -> List(List(U8))
  from_input = |input| input.split_on("\n").map(|row| row.to_utf8())

  get_cell = |grid, x, y| {
    grid.get(y)?.get(x)
  }
}
