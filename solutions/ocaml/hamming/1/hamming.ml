open Base

type nucleotide = A | C | G | T

let hamming_distance strand1 strand2 =
  match List.zip strand1 strand2 with
  | List.Or_unequal_lengths.Ok pairs ->
    pairs
    |> List.filter (!=)
    |> List.length

  | List.Or_unequal_lengths.Unequal_lengths ->
    (Error "strands must be of equal length")
