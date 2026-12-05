import "day5_ex.txt" as test_raw : Str
import "day5_input.txt" as input_raw : Str
import re.Regex

test = test_raw.trim()
input = input_raw.trim()

Day5 :: [].{
	answers = || (all_three_press_numbers(input), all_number_less_than_5_digits(input))
}

all_number_less_than_5_digits = |buttons| {
  microwave = Microwave.with_buttons(buttons)
  var $queue = [microwave]
  var $seen = Set.empty()
  var $numbers = Set.empty()
  while !$queue.is_empty() {
    current_microwave = $queue.first() ?? crash "Bad times"
    $queue = $queue.drop_first(1)
    if current_microwave.display.count_utf8_bytes() <= 4 {
      $numbers = $numbers.insert(current_microwave.display)
      for button in current_microwave.buttons {
        new_microwave = current_microwave.press_button(button)
        new_state = new_microwave.display
        if !$seen.contains(new_state) {
          $seen = $seen.insert(new_state)
          $queue = $queue.append(new_microwave)
        }
      }
    }
  }
  $numbers
    .to_list()
    .map(|display| U64.from_str(display) ?? crash "Shouldn't be here")
    .sum()
}

all_three_press_numbers = |buttons| {
  microwave = Microwave.with_buttons(buttons)
  var $queue = [(microwave, 0)]
  var $seen = Set.empty()
  var $numbers = Set.empty()
  while !$queue.is_empty() {
    (current_microwave, presses) = $queue.first() ?? crash "Bad times"
    $queue = $queue.drop_first(1)
    if presses == 3 {
      $numbers = $numbers.insert(current_microwave.display)
    } else {
      for button in current_microwave.buttons {
        new_microwave = current_microwave.press_button(button)
        new_presses = presses + 1
        new_state = (new_microwave.display, new_presses)
        if !$seen.contains(new_state) {
          $seen = $seen.insert(new_state)
          $queue = $queue.append((new_microwave, new_presses))
        }
      }
    }
  }
  $numbers
    .to_list()
    .map(|display| U64.from_str(display) ?? crash "Shouldn't be here")
    .sum()
}

Microwave := { display: Str, buttons: List(Button) }.{
  button_reg = Regex.build("(?<=\\[)[^\\[\\]]+(?=\\])")

  with_buttons : Str -> Microwave
  with_buttons = |text| {
    bytes = text.to_utf8()
    tokens = Regex.find_all(button_reg, bytes).map(|span|
        Str.from_utf8_lossy(bytes.sublist(
        { start: span.start, len: span.end - span.start })
      )
    )
    buttons = match tokens.map_try(parse_token) {
      Ok(parsed) => parsed
      Err(InvalidButton(token)) => crash "Invalid button token: [${token}]"
    }
    {display: "0", buttons: buttons}
  }

  parse_token : Str -> Try(Button, [InvalidButton(Str)])
  parse_token = |token| {
    parse_number = |text| {
      if text.to_utf8().all(|byte| byte >= '0' and byte <= '9') {
        U64.from_str(text).map_err(|_| InvalidButton(token))
      } else {
        Err(InvalidButton(token))
      }
    }

    match token {
      "oct" => Ok(Oct)
      "bksp" => Ok(Backspace)
      _ => if token.starts_with("*") {
        parse_number(token.drop_prefix("*")).map_ok(|n| Multiply(n))
      } else if token.starts_with("/") {
        parse_number(token.drop_prefix("/")).map_ok(|n| Divide(n))
      } else {
        match token.split_on("->") {
          [source, replacement] => {
            a = parse_number(source)?
            b = parse_number(replacement)?
            Ok(Replace(a, b))
          }
          [digits] => parse_number(digits).map_ok(|n| Digit(n))
          _ => Err(InvalidButton(token))
        }
      }
    }
  }

  press_button : Microwave, Button -> Microwave
  press_button = |microwave, button| {
    new_display = match button {
      Digit(n) => if microwave.display == "0" {
        Ok(n.to_str())
      } else {
        Ok("${microwave.display}${n.to_str()}")
      }
      Multiply(n) => Ok((display_to_U64(microwave) * n).to_str())
      Divide(n) => Ok((display_to_U64(microwave) // n).to_str())
      Replace(a, b) => Ok(microwave.display.replace_each(a.to_str(), b.to_str()))
      Oct => Ok(display_to_U64(microwave) |> oct)
      Backspace => if microwave.display.count_utf8_bytes() == 1 {
        Ok("0")
      } else {
        microwave.display.drop_last_bytes(1)
      }
    }
    match new_display {
      Ok(nd) => { ..microwave, display: nd }
      Err(err) => crash "Error Pressing Button: ${Str.inspect(err)}"
    }
  }

  oct = |num| {
    if num == 0 {
      return "0"
    }
    var $n = num
    var $result = ""
    while $n > 0 {
      $result = ($n % 8).to_str().concat($result)
      $n = $n // 8
    }
    $result
  }

  expect {
      microwave = Microwave.{ display: "0", buttons: [] }
      updated = microwave.press_button(Digit(9))
      updated.display == "9"
  }
  expect {
      var $microwave = Microwave.{ display: "0", buttons: [] }
      $microwave = $microwave.press_button(Digit(9))
      $microwave = $microwave.press_button(Digit(0))
      $microwave.display == "90"
  }
  expect {
      var $microwave = Microwave.{ display: "0", buttons: [] }
      $microwave = $microwave.press_button(Digit(0))
      $microwave = $microwave.press_button(Digit(0))
      $microwave = $microwave.press_button(Digit(0))
      $microwave.display == "0"
  }
  expect {
      var $microwave = Microwave.{ display: "101", buttons: [] }
      $microwave = $microwave.press_button(Replace(1, 8))
      $microwave.display == "808"
  }
  expect {
      var $microwave = Microwave.{ display: "26", buttons: [] }
      $microwave = $microwave.press_button(Backspace)
      $microwave.display == "2"
  }
  expect {
      var $microwave = Microwave.{ display: "26", buttons: [] }
      $microwave = $microwave.press_button(Backspace)
      $microwave = $microwave.press_button(Backspace)
      $microwave.display == "0"
  }
  expect {
      var $microwave = Microwave.{ display: "26", buttons: [] }
      $microwave = $microwave.press_button(Backspace)
      $microwave = $microwave.press_button(Backspace)
      $microwave = $microwave.press_button(Backspace)
      $microwave.display == "0"
  }

  display_to_U64 = |microwave| match U64.from_str(microwave.display) {
    Ok(display) => display
    Err(_) => crash "Invalid Display"
  }
}

Button := [
    Digit(U64),
    Multiply(U64),
    Divide(U64),
    Replace(U64, U64),
    Oct,
    Backspace,
]

expect all_three_press_numbers(test) == 4268
expect all_three_press_numbers(input) == 21665

expect all_number_less_than_5_digits(test) == 35332647
expect all_number_less_than_5_digits(input) == 40020712
