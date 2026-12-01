import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

/// Read `input/dayNN.txt`, trimmed. Panics with a helpful message if missing.
pub fn read_input(day: Int) -> String {
  read_day_file(day, "")
}

/// Read `input/dayNN_example.txt`, trimmed. Panics with a helpful message if missing.
pub fn read_example(day: Int) -> String {
  read_day_file(day, "_example")
}

fn read_day_file(day: Int, suffix: String) -> String {
  let path =
    "input/day"
    <> string.pad_start(int.to_string(day), 2, "0")
    <> suffix
    <> ".txt"
  case simplifile.read(path) {
    Ok(contents) -> string.trim(contents)
    Error(_) -> panic as { "Could not read " <> path }
  }
}

/// Split input into non-empty lines.
pub fn lines(input: String) -> List(String) {
  input
  |> string.split("\n")
  |> list.filter(fn(line) { line != "" })
}

/// Print both answers for a day.
pub fn report(day: Int, part1: Int, part2: Int) -> Nil {
  io.println("Day " <> int.to_string(day))
  io.println("  Part 1: " <> int.to_string(part1))
  io.println("  Part 2: " <> int.to_string(part2))
}
