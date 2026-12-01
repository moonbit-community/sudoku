///|
#export_name("init_values")
pub fn init_values() -> Grid[@sorted_set.SortedSet[Char]] {
  let digits = @sorted_set.SortedSet(cols.to_array())
  Grid::new(digits)
}

///|
#export_name("solve_values")
pub fn solve_values(
  values : Grid[@sorted_set.SortedSet[Char]],
) -> Grid[@sorted_set.SortedSet[Char]] {
  match search(values) {
    None => abort("solve() : cant solve")
    Some(v) => v
  }
}

///|
#export_name("ij_assign")
pub fn ij_assign(
  values : Grid[@sorted_set.SortedSet[Char]],
  i : Int32,
  j : Int32,
  val : Int32,
) -> Bool {
  let key = "\{Int::unsafe_to_char(rows[i].to_int())}\{Int::unsafe_to_char(cols[j].to_int())}"
  let val = Int32::unsafe_to_char(val + 48)
  assign(values, key, val)
}

///|
#export_name("ij_read")
pub fn ij_read(
  values : Grid[@sorted_set.SortedSet[Char]],
  i : Int32,
  j : Int32,
) -> Int32 {
  let key = "\{Int::unsafe_to_char(rows[i].to_int())}\{Int::unsafe_to_char(cols[j].to_int())}"
  let digit = values[key].min()
  digit.to_int() - 48
}
