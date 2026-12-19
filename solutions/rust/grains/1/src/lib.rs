pub fn square(sqr: u32) -> u64 {
    match sqr {
        1..=64 => 1u64 << (sqr - 1),
        _ => panic!("Square must be between 1 and 64"),
    }
}

pub fn total() -> u64 {
    u64::MAX
}
