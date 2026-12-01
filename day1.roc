import "day1_input.txt" as raw: Str

ids = raw.split_on("\n") |> List.drop_last(1) |> List.map(|id| U32.from_str(id) ?? 0)

count = |items| {
  items.fold(Dict.empty(), |dict, item| {
    dict.update(item, |maybe| {
      match maybe {
        Err(_) => Ok(1)
        Ok(n) => Ok(n + 1)
      }
    })
  })
}

top3 = count(ids)
  |> Dict.to_list()
  |> List.sort_by_reversed(|(_, y)| y)
  |> List.take_first(3)
  |> List.map(|(x, _)| x)

main! = |_| {
  multiplied = top3.fold(1, U32.times)
  echo!("${multiplied.to_str()}\n")
  Ok({})
}
