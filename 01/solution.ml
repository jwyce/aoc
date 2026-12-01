open Core

let read_input () = In_channel.read_lines "01/input.txt" |> List.map ~f:Int.of_string

let counts ids =
  let tbl = Hashtbl.create (module Int) in
  List.iter ids ~f:(Hashtbl.incr tbl);
  Hashtbl.to_alist tbl

let part1 ids =
  counts ids
  |> List.sort ~compare:(fun (_, a) (_, b) -> Int.compare b a)
  |> Fn.flip List.take 3
  |> List.fold ~init:1 ~f:(fun acc (id, _) -> acc * id)

let part2 ids =
  counts ids
  |> List.sort ~compare:(fun (_, a) (_, b) -> Int.compare a b)
  |> Fn.flip List.take 3
  |> List.fold ~init:1 ~f:(fun acc (id, _) -> acc * id)

let () =
  let lines = read_input () in
  printf "Part 1: %d\n" (part1 lines);
  printf "Part 2: %d\n" (part2 lines)
