open Unix

let () =
  let p = print_endline in
  
  (* Here's a basic example of formatting a time *)
  let t = gettimeofday () in
  p (Printf.sprintf "%.0f" t);
  
  (* Time parsing uses string manipulation in OCaml *)
  let t1 = Unix.gmtime (Unix.gmtime (Unix.strptime "2012-11-01T22:08:41+00:00" "%Y-%m-%dT%H:%M:%S%z")) in
  p (Printf.sprintf "%s" (Unix.mktime t1 |> snd |> Unix.gmtime |> Unix.string_of_tm));
  
  (* Custom time formatting *)
  let custom_format tm format =
    format
    |> Str.global_replace (Str.regexp "%H") (Printf.sprintf "%02d" tm.tm_hour)
    |> Str.global_replace (Str.regexp "%M") (Printf.sprintf "%02d" tm.tm_min)
    |> Str.global_replace (Str.regexp "%Y") (string_of_int (tm.tm_year + 1900))
    |> Str.global_replace (Str.regexp "%m") (Printf.sprintf "%02d" (tm.tm_mon + 1))
    |> Str.global_replace (Str.regexp "%d") (Printf.sprintf "%02d" tm.tm_mday)
  in
  
  let now = Unix.localtime (Unix.time ()) in
  p (custom_format now "%H:%M");
  p (custom_format now "%a %b %d %H:%M:%S %Y");
  
  (* For purely numeric representations you can use Printf *)
  Printf.printf "%d-%02d-%02dT%02d:%02d:%02d-00:00\n"
    (now.tm_year + 1900) (now.tm_mon + 1) now.tm_mday
    now.tm_hour now.tm_min now.tm_sec;
  
  (* Parsing will raise an exception on malformed input *)
  try
    let _ = Unix.strptime "8:41PM" "%I:%M%p" in
    p "Parsing succeeded"
  with
  | Unix.Unix_error(_, _, _) -> p "Parsing failed"