open Core

module Coordinate = struct
  module T = struct
    type t = int * int [@@deriving sexp_of, compare, equal]
  end

  include T
  include Comparator.Make (T)
end

let length = 4

type direction =
  | Up
  | Down
  | Left
  | Right

module Board = struct
  type tile = int option [@@deriving equal]
  type t = tile Map.M(Coordinate).t [@@deriving equal]

  let all_coordinates = List.cartesian_product (List.range 0 length) (List.range 0 length)

  let spawn_random_tile t =
    let empty_coordinates =
      List.filter all_coordinates ~f:(fun coord -> Map.find_exn t coord |> Option.is_none)
    in
    let new_tile = if Random.int 10 = 0 then Some 4 else Some 2 in
    if List.is_empty empty_coordinates
    then t
    else (
      let key = List.random_element_exn empty_coordinates in
      Map.set t ~key ~data:new_tile)
  ;;

  let empty =
    List.map all_coordinates ~f:(fun coord -> coord, None)
    |> Map.of_alist_exn (module Coordinate)
  ;;

  let start () = empty |> spawn_random_tile |> spawn_random_tile

  let rotate t =
    Map.map_keys_exn (module Coordinate) t ~f:(fun (x, y) -> length - 1 - y, x)
  ;;

  let rotate_n_times t n = Fn.apply_n_times ~n:(n % 4) rotate t

  let shuffle_row_left t y =
    let new_row =
      List.range 0 length
      |> List.fold ~init:[] ~f:(fun new_row x ->
        match Map.find_exn t (x, y) with
        | None -> new_row
        | Some num ->
          (match new_row with
           | (n, false) :: tl when n = num -> (n * 2, true) :: tl
           | l -> (num, false) :: l))
      |> List.rev
      |> List.map ~f:fst
      |> List.map ~f:Option.some
    in
    let new_row = new_row @ List.init (length - List.length new_row) ~f:(fun _ -> None) in
    List.foldi new_row ~init:t ~f:(fun x t tile -> Map.set t ~key:(x, y) ~data:tile)
  ;;

  let move_left t = List.range 0 length |> List.fold ~init:t ~f:shuffle_row_left

  let move t dir =
    let rotate_count =
      match dir with
      | Left -> 0
      | Right -> 2
      | Down -> 1
      | Up -> 3
    in
    let t = rotate_n_times t rotate_count |> move_left in
    rotate_n_times t (4 - rotate_count)
  ;;

  let valid_move t dir =
    let new_board = move t dir in
    not (equal new_board t)
  ;;

  let take_turn t dir = if valid_move t dir then move t dir |> spawn_random_tile else t
  let valid_moves t = List.filter [ Up; Down; Left; Right ] ~f:(valid_move t)
  let game_over t = valid_moves t |> List.is_empty
  let random_move_exn t = valid_moves t |> List.random_element_exn

  let show (t : t) =
    for y = 0 to length - 1 do
      for x = 0 to length - 1 do
        let num = Map.find_exn t (x, y) |> Option.value ~default:0 in
        print_string [%string "%{num#Int:6}"]
      done;
      print_endline ""
    done
  ;;

  let rec play_random_game turn_count t =
    print_s [%message "" (turn_count : int)];
    show t;
    print_endline "--------------------";
    if game_over t
    then ()
    else (
      let move = random_move_exn t in
      play_random_game (turn_count + 1) (take_turn t move))
  ;;
end

let run () =
  let start_board = Board.start () in
  Board.play_random_game 0 start_board
;;

let%expect_test "shuffle row left" =
  let board = Board.empty in
  let board =
    Map.set board ~key:(0, 0) ~data:(Some 2)
    |> Map.set ~key:(1, 0) ~data:(Some 2)
    |> Map.set ~key:(3, 0) ~data:(Some 4)
  in
  Board.show board;
  [%expect
    {|
    2     2     0     4
    0     0     0     0
    0     0     0     0
    0     0     0     0 |}];
  let shuffled_board = Board.shuffle_row_left board 0 in
  Board.show shuffled_board;
  [%expect
    {|
    4     4     0     0
    0     0     0     0
    0     0     0     0
    0     0     0     0 |}]
;;
