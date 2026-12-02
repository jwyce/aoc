open Base
open Stdio

let waypoints = function
  | 'r' -> 0
  | 'o' -> 1
  | 'y' -> 2
  | 'g' -> 3
  | 'b' -> 4
  | 'v' -> 5
  | c -> Printf.failwithf "unknown color %c" c ()

let read_input () =
  In_channel.read_all "02/input.txt"
  |> String.strip |> String.to_list |> List.map ~f:waypoints

let dist ~from ~to_ = match (to_ - from) % 6 with 0 -> 6 | d -> d

let part1 instructions =
  List.fold instructions ~init:(0, 0) ~f:(fun (pos, total) i ->
      (i, total + dist ~from:pos ~to_:i))
  |> snd

let part2 instructions =
  let counts = Array.create ~len:6 0 in
  List.iter instructions ~f:(fun i -> counts.(i) <- counts.(i) + 1);
  let rec go pos total =
    let by_dist = Comparable.lift Int.compare ~f:(fun c -> dist ~from:pos ~to_:c) in
    match
      List.range 0 6
      |> List.filter ~f:(fun c -> counts.(c) > 0)
      |> List.max_elt ~compare:by_dist
    with
    | None -> total
    | Some i ->
        counts.(i) <- counts.(i) - 1;
        go i (total + dist ~from:pos ~to_:i)
  in
  go 0 0

let () =
  let lines = read_input () in
  printf "Part 1: %d\n" (part1 lines);
  printf "Part 2: %d\n" (part2 lines)
