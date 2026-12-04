import "day4_test.txt" as test_raw : Str
import "day4_input.txt" as input_raw : Str

test = test_raw.trim().split_on("\n")
input = input_raw.trim().split_on("\n")

Day4 :: [].{
	answers = || (count_instructions(input) ?? 0, part2(input))
}

count_instructions = |barcodes| {
  counts = barcodes.map_try(|barcode| smallest_instructions(barcode))?
  Ok(counts.sum())
}

smallest_instructions = |barcode| {
  chars = barcode.to_utf8()
  for p in 1..<chars.len() {
    var $prefix = List.repeat('?', p)
    var $valid = True
    for (i, c) in chars.iter().with_index() {
      if c != '?' {
        slot = i % p
        if $prefix.get(slot)? == '?' {
          $prefix = $prefix.set(slot, c)?
        } else if $prefix.get(slot)? != c {
          $valid = False
          break
        }
      }
    }
    if $valid {
      return Ok(p)
    }
  }
  Ok(chars.len())
}

part2 = |_text| 1

expect count_instructions(test)? == 16
expect count_instructions(input)? == 7960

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
