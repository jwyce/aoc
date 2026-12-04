open Base
open Stdio

let read_input () = In_channel.read_lines "03/input.txt" |> Array.of_list

let is_tree grid ~row ~col =
  row >= 0
  && row < Array.length grid
  && col >= 0
  && col < String.length grid.(row)
  && Char.equal grid.(row).[col] '#'

let trees grid =
  Array.to_list grid
  |> List.concat_mapi ~f:(fun row line ->
      String.to_list line
      |> List.filter_mapi ~f:(fun col ch ->
          if Char.equal ch '#' then Some (row, col) else None))

(* edge (dx, dy) from (row, col); turned 90° it is (-dy, dx) *)
let is_square grid (row, col) (dx, dy) =
  is_tree grid ~row:(row + dy) ~col:(col + dx)
  && is_tree grid ~row:(row + dx) ~col:(col - dy)
  && is_tree grid ~row:(row + dy + dx) ~col:(col + dx - dy)

let count_squares grid ~steps =
  List.sum
    (module Int)
    (trees grid)
    ~f:(fun corner -> List.count steps ~f:(is_square grid corner))

let size grid = Int.max (Array.length grid) (String.length grid.(0))

let part1 grid =
  let steps = List.range 1 (size grid) |> List.map ~f:(fun d -> (d, 0)) in
  count_squares grid ~steps

let part2 grid =
  let n = size grid in
  let steps = List.cartesian_product (List.range 1 n) (List.range 0 n) in
  count_squares grid ~steps

let () =
  let grid = read_input () in
  printf "Part 1: %d\n" (part1 grid);
  printf "Part 2: %d\n" (part2 grid)
