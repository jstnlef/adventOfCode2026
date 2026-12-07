app [main!] {
	re: "../roc-regex/package/main.roc",
}

import day1/Day1
import day2/Day2
import day3/Day3
import day4/Day4
import day5/Day5
import day6/Day6

days = [Day1.answers, Day2.answers, Day3.answers, Day4.answers, Day5.answers]

main! = |_| {
	for (i, answers) in days.iter().with_index() {
		(p1, p2) = answers()
		echo!("Day ${(i + 1).to_str()} - Part 1: ${p1.to_str()}, Part 2: ${p2.to_str()}\n")
	}
	Ok({})
}
