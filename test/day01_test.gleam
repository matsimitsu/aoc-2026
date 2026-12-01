import aoc/util
import day01
import gleam/dict

fn example() -> String {
  util.read_example(1)
}

pub fn part1_test() {
  assert day01.part1(example()) == 186_276
}

pub fn part2_test() {
  assert day01.part2(example()) == 193_050
}

pub fn parse_test() {
  assert day01.parse("1\n22\n333") == [1, 22, 333]
}

pub fn frequencies_test() {
  assert day01.frequencies([5, 3, 5, 5, 3, 7])
    == dict.from_list([#(5, 3), #(3, 2), #(7, 1)])
}

pub fn commonness_test() {
  let counts = dict.from_list([#(5, 3), #(3, 2), #(7, 1)])
  assert day01.commonness(counts, day01.MostCommon, 2) == [5, 3]

  assert day01.commonness(counts, day01.LeastCommon, 2) == [7, 3]
}
