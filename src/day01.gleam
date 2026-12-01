import aoc/util
import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/pair

pub fn main() -> Nil {
  let input = util.read_input(1)
  util.report(1, part1(input), part2(input))
}

pub fn part1(input: String) -> Int {
  input
  |> parse
  |> frequencies
  |> commonness(by: MostCommon, take: 3)
  |> int.product
}

pub fn part2(input: String) -> Int {
  input
  |> parse
  |> frequencies
  |> commonness(by: LeastCommon, take: 3)
  |> int.product
}

/// Parse the input file as a list of numbers (per line)
pub fn parse(input: String) -> List(Int) {
  use line <- list.map(util.lines(input))
  case int.parse(line) {
    Ok(id) -> id
    Error(_) -> panic as "invalid ID"
  }
}

/// Count frequencies of A
pub fn frequencies(items: List(a)) -> Dict(a, Int) {
  use counts, item <- list.fold(items, dict.new())
  use existing <- dict.upsert(counts, item)
  option.unwrap(existing, 0) + 1
}

pub type Commonness {
  MostCommon
  LeastCommon
}

/// Gets the top x items, by CommonNess (MostCommon/LeastCommon)
pub fn commonness(
  counts: Dict(a, Int),
  by c: Commonness,
  take n: Int,
) -> List(a) {
  let by_count = fn(a: #(x, Int), b: #(x, Int)) { int.compare(a.1, b.1) }
  let compare = case c {
    MostCommon -> order.reverse(by_count)
    LeastCommon -> by_count
  }
  counts
  // Convert dictionary to list
  |> dict.to_list
  // Sort list by order
  |> list.sort(compare)
  // Get the $n top items
  |> list.take(n)
  // Return a list of values, counts removed
  |> list.map(pair.first)
}
