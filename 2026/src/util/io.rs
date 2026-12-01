use std::fs;

pub fn read_ints(path: &str) -> Vec<i32> {
    let input = fs::read_to_string(path).expect("failed to get an input");
    return input
        .trim_end()
        .split("\n")
        .map(|s| s.parse::<i32>().unwrap())
        .collect();
}
