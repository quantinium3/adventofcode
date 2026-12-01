use std::{collections::HashMap, fs};

fn main() {
    let freq = fs::read_to_string("input")
        .unwrap()
        .lines()
        .map(|v| v.parse::<usize>().unwrap())
        .fold(HashMap::new(), |mut m, v| {
            *m.entry(v).or_insert(0usize) += 1;
            m
        });

    let mut v: Vec<_> = freq.into_iter().collect();
    v.sort_unstable_by_key(|&(_, count)| count);

    let q1: usize = v.iter().rev().take(3).map(|&(val, _)| val).product();
    let q2: usize = v.iter().take(3).map(|&(val, _)| val).product();

    println!("q1: {q1}, q2: {q2}");
}
