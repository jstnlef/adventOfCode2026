# Advent of Code 2026
My puzzle solutions in [Roc](https://www.roc-lang.org/).

## Run
Install the [Roc compiler](https://roc-lang.org/install/). These commands were checked with Roc 0.1.0. From the repository root, run:

```sh
roc main.roc
```
The runner prints both answers for each day.

## Test
```sh
roc test main.roc        # Run all days' tests
roc test day1/Day1.roc   # Run just Day 1's tests
```

## Project layout
- [main.roc](main.roc) registers each day's `answers` function in day order.
- day[N] folders contain the solutions, example inputs, and puzzle inputs. Each day's `answers()` runs both parts against the puzzle input and returns a pair of `U64` values.
- [Utils.roc](Utils.roc) contains shared helpers.
