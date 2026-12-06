import "day5_ex.txt" as test_raw : Str
import "day5_input.txt" as input_raw : Str
import re.Regex

test = test_raw.trim()

input = input_raw.trim()

Day5 :: [].{
	answers = || (all_three_press_numbers(input), all_number_less_than_5_digits(input))
}

expect all_three_press_numbers(test) == 4268
expect all_three_press_numbers(input) == 21665

expect all_number_less_than_5_digits(test) == 35332647
expect all_number_less_than_5_digits(input) == 40020712

SearchRule : [ExactPresses(U64), MaxDigits(U64)]

all_three_press_numbers = |buttons| sum_reachable(buttons, ExactPresses(3))

all_number_less_than_5_digits = |buttons| sum_reachable(buttons, MaxDigits(4))

sum_reachable : Str, SearchRule -> U64
sum_reachable = |buttons, rule| {
	initial = Microwave.with_buttons(buttons)
	seen_key = |display, presses| match rule {
		ExactPresses(_) => (display, presses)
		MaxDigits(_) => (display, 0)
	}
	var $queue = [(initial, 0)]
	var $seen = Set.empty().insert(seen_key(initial.display, 0))
	var $numbers = Set.empty()

	while !$queue.is_empty() {
		(microwave, presses) = $queue.first() ?? crash "Bad times"
		$queue = $queue.drop_first(1)

		(collect, expand) = match rule {
			ExactPresses(limit) => (presses == limit, presses < limit)
			MaxDigits(limit) => {
				fits = microwave.display.count_utf8_bytes() <= limit
				(fits, fits)
			}
		}

		if collect {
			$numbers = $numbers.insert(microwave.display)
		}
		if expand {
			for button in microwave.buttons {
				next = microwave.press_button(button)
				next_presses = presses + 1
				key = seen_key(next.display, next_presses)
				if !$seen.contains(key) {
					$seen = $seen.insert(key)
					$queue = $queue.append((next, next_presses))
				}
			}
		}
	}
	$numbers
		.to_list()
		.map(|display| U64.from_str(display) ?? crash "Shouldn't be here")
		.sum()
}

Microwave := { display : Str, buttons : List(Button) }.{
	button_reg = Regex.build("(?<=\\[)[^\\[\\]]+(?=\\])")

	with_buttons : Str -> Microwave
	with_buttons = |text| {
		bytes = text.to_utf8()
		tokens = Regex.find_all(button_reg, bytes).map(|span|
			Str.from_utf8_lossy(bytes.sublist({ start: span.start, len: span.end - span.start })))
		buttons = match tokens.map_try(parse_token) {
			Ok(parsed) => parsed
			Err(InvalidButton(token)) => crash "Invalid button token: [${token}]"
		}
		{ display: "0", buttons: buttons }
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
