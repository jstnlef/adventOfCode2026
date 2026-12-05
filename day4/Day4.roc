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
  initial = Ok(List.repeat('?', pattern_len))
  result = chars.fold_with_index_until(initial, |state, c, i| {
    match state {
      Ok(prefix) => {
        if c == '?' {
          Continue(state)
        } else {
          slot = i % pattern_len
          match prefix.get(slot) {
            Ok('?') => match prefix.set(slot, c) {
              Ok(updated) => Continue(Ok(updated))
              Err(err) => Break(Err(err))
            }
            Ok(previous) => if previous == c {
              Continue(state)
            } else {
              Break(Err(Conflict))
            }
            Err(err) => Break(Err(err))
          }
        }
      }
      Err(_) => Break(state)
    }
  })

  match result {
    Ok(_) => Ok(True)
    Err(Conflict) => Ok(False)
    Err(OutOfBounds) => Err(OutOfBounds)
  }
}

expect count_instructions(test.split_on("\n"))? == 16
expect count_instructions(input.split_on("\n"))? == 7960

expect smallest_instructions(test.replace_each("\n", ""))? == 29
expect smallest_instructions(test2.replace_each("\n", ""))? == 16
expect smallest_instructions(input.replace_each("\n", ""))? == 1681
