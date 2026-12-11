let power base exponent =
  let rec multiply result remaining =
    if remaining = 0 then result
    else multiply (result * base) (remaining - 1)
  in
  multiply 1 exponent

let digits number =
  let rec collect remaining acc =
    if remaining = 0 then acc
    else collect (remaining / 10) ((remaining mod 10) :: acc)
  in
  if number = 0 then [0] else collect number []

let validate number =
  if number < 0 then false
  else
    let number_digits = digits number in
    let digit_count = List.length number_digits in
    number_digits
      |> List.fold_left (fun sum digit -> sum + power digit digit_count) 0
      |> ( = ) number
