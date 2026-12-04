import "day4_test.txt" as test_raw : Str
import "day4_test2.txt" as test2_raw : Str
import "day4_input.txt" as input_raw : Str

test = test_raw.trim()
test2 = test2_raw.trim()
input = input_raw.trim()

Day4 :: [].{
  answers = || (count_instructions(input.split_on("\n")) ?? 0, smallest_instructions(input.replace_each("\n", "")) ?? 0)
}

count_instructions = |barcodes| {
  barcodes.map_try(|barcode| smallest_instructions(barcode))?.sum() |> Ok
}

smallest_instructions = |barcode| {
  chars = barcode.to_utf8()
  for pattern_len in 1..<chars.len() {
    if pattern_repeats(chars, pattern_len)? {
      return Ok(pattern_len)
    }
  }
  Ok(chars.len())
}

pattern_repeats = |chars, pattern_len| {
  var $prefix = List.repeat('?', pattern_len)
  var $valid = True
  for (i, c) in chars.iter().with_index() {
    if c != '?' {
      slot = i % pattern_len
      if $prefix.get(slot)? == '?' {
        $prefix = $prefix.set(slot, c)?
      } else if $prefix.get(slot)? != c {
        $valid = False
        break
      }
    }
  }
  Ok($valid)
}

expect count_instructions(test.split_on("\n"))? == 16
expect count_instructions(input.split_on("\n"))? == 7960

expect smallest_instructions(test.replace_each("\n", ""))? == 29
expect smallest_instructions(test2.replace_each("\n", ""))? == 16
expect smallest_instructions(input.replace_each("\n", ""))? == 1681
