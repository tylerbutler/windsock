import gleam/json
import unitest
import windsock

pub fn main() {
  unitest.main()
}

pub fn encodes_event_with_positional_args_test() {
  let assert "42[\"op\",\"c1\",7]" =
    windsock.encode("op", [json.string("c1"), json.int(7)])
}

pub fn encodes_event_with_no_args_test() {
  let assert "42[\"nack\"]" = windsock.encode("nack", [])
}

pub fn decodes_event_frame_test() {
  let assert Ok(incoming) = windsock.decode("42[\"op\",\"c1\"]")
  let assert "op" = incoming.event
}

pub fn rejects_non_event_packets_test() {
  let assert Error(_) = windsock.decode("40")
}
