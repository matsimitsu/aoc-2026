# Advent of Code 2026

Solutions to [Advent of Code 2026](https://adventofcode.com/2026) in [Gleam](https://gleam.run), running on Erlang.

## Setup

Gleam and Erlang are managed with [mise](https://mise.jdx.dev):

```sh
mise install
```

## Usage

```sh
mise run new 3     # create src/day03.gleam, test/day03_test.gleam and input/day03_example.txt
mise run day 3     # run day 3 against input/day03.txt
mise run test      # run all tests (the puzzle examples)
```

The day can be given as `3` or `03`. `new` refuses to overwrite a day that already exists.

## Daily workflow

1. `mise run new N` to generate the day from the template.
2. Paste the puzzle's example input into `input/dayNN_example.txt` and the expected answers into `test/dayNN_test.gleam`, then `mise run test`.
3. Save your puzzle input to `input/dayNN.txt` and `mise run day N`.

Puzzle inputs and examples are gitignored, since Advent of Code asks you not to publish them.

## Layout

```
input/            puzzle inputs and examples (gitignored)
mise-tasks/       the `new` and `day` mise tasks
src/aoc/util.gleam  shared helpers: read_input, read_example, lines, report
src/dayNN.gleam   one module per day: main, part1, part2
test/dayNN_test.gleam  tests against the puzzle examples
```

Each day is a module with its own `main`, so it can also be run directly with `gleam run -m dayNN`.
