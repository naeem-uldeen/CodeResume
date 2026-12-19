pub fn is_leap_year(year: u64) -> bool {
    year & if year % 25 == 0 { 15 } else { 3 } == 0
}
