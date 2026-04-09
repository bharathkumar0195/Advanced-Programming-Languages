let mean lst =
  let sum = List.fold_left (+) 0 lst in
  float_of_int sum /. float_of_int (List.length lst)
let median lst =
  let sorted = List.sort compare lst in
  let n = List.length sorted in
  if n mod 2 = 0 then
    (float_of_int (List.nth sorted (n/2 - 1)) +. float_of_int (List.nth sorted (n/2))) /. 2.0
  else
    float_of_int (List.nth sorted (n/2))
let mode lst =
  let counts =
    List.fold_left (fun acc x ->
      let count = try List.assoc x acc with Not_found -> 0 in
      (x, count + 1) :: List.remove_assoc x acc
    ) [] lst
  in
  let max_count = List.fold_left (fun acc (_, c) -> max acc c) 0 counts in
  List.filter (fun (_, c) -> c = max_count) counts
  |> List.map fst
let () =
  let lst = [1;2;2;3;4;5] in
  Printf.printf "Mean: %.2f\n" (mean lst);
  Printf.printf "Median: %.2f\n" (median lst);
  print_string "Mode(s): ";
  List.iter (Printf.printf "%d ") (mode lst);
  print_newline ()