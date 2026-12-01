use std::collections::HashMap;

use crate::util;

pub fn solve() {
    let path = "src/day01/example.txt";
    let ints = util::io::read_ints(path);

    let result = p2(&ints);
    println!("result: {result}")
}

#[allow(dead_code)]
fn p1(list: &[i32]) -> i64 {
    let mut map: HashMap<i32, i32> = HashMap::new();
    list.iter().for_each(|n| match map.get(n) {
        Some(v) => {
            let value = v + 1;
            map.insert(*n, value);
        }
        None => {
            map.insert(*n, 1);
        }
    });

    let mut v: Vec<_> = map.into_iter().collect();
    v.sort_by(|x, y| y.1.cmp(&x.1));
    let most: Vec<i64> = v.iter().take(3).map(|n| i64::from(n.0)).collect();
    return most.iter().fold(1, |acc, x| acc * x);
}

#[allow(dead_code)]
fn p2(list: &[i32]) -> i64 {
    let mut map: HashMap<i32, i32> = HashMap::new();
    list.iter().for_each(|n| match map.get(n) {
        Some(v) => {
            let value = v + 1;
            map.insert(*n, value);
        }
        None => {
            map.insert(*n, 1);
        }
    });

    let mut v: Vec<_> = map.into_iter().collect();
    v.sort_by(|x, y| x.1.cmp(&y.1));
    let least: Vec<i64> = v.iter().take(3).map(|n| i64::from(n.0)).collect();
    return least.iter().fold(1, |acc, x| acc * x);
}

#[cfg(test)]
mod tests {
    // use super::*;

    use crate::day01::solution::{p1, p2, util::io::read_ints};

    #[test]
    fn test_p1_example() {
        let path = "src/day01/example.txt";
        let ints = read_ints(path);

        let result = p1(&ints);
        assert_eq!(186276, result)
    }

    #[test]
    fn test_p1() {
        let path = "src/day01/input.txt";
        let ints = read_ints(path);

        let result = p1(&ints);
        assert_eq!(65837772, result)
    }

    #[test]
    fn test_p2_example() {
        let path = "src/day01/example.txt";
        let ints = read_ints(path);

        let result = p2(&ints);
        assert_eq!(193050, result)
    }

    #[test]
    fn test_p2() {
        let path = "src/day01/input.txt";
        let ints = read_ints(path);

        let result = p2(&ints);
        assert_eq!(49776384, result)
    }
}
