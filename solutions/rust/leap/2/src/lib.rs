pub fn is_leap_year(year: u64) -> bool {
    year.is_multiple_of(if year.is_multiple_of(25) { 16 } else { 4 })
}
