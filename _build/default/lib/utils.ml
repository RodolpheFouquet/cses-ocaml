let read_int () = read_line () |> int_of_string

let read_ints () = 
  read_line () 
  |> String.split_on_char ' '
  |> List.map int_of_string

let print_int_list lst =
  lst 
  |> List.map string_of_int
  |> String.concat " "
  |> print_endline