/*
Brute Force

use std::collections::VecDeque;

impl Solution {
    pub fn candy_distribution(num_adults: i32, num_children: i32) -> i32 {
        let mut adults: VecDeque<i32> = (0..num_adults).map(|_| 0).collect();
        let mut children: VecDeque<i32> = (0..num_children).map(|_| 0).collect();
        children.push_back(1);
        let mut t = 0;
        loop {
            let (mut for_kids, mut for_adults) = (8usize, 4usize);
            if children.len() < for_kids {
                for_adults += for_kids - children.len();
            }
            if adults.len() < for_adults {
                for_kids += for_adults - adults.len();
            }
            for _ in 0..for_adults.min(adults.len()) {
                adults.pop_front();
            }
            for _ in 0..for_kids.min(children.len()) {
                if children.pop_front() == Some(1) {
                    return t;
                }
            }
            t += 5;
        }
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn candy_distribution(num_adults: i32, num_children: i32) -> i32 {
        let (mut adults, mut kids, mut t) = (num_adults, num_children + 1, 0);
        loop {
            let kids_get = kids.min(8 + (4 - adults).max(0));
            let adults_get = adults.min(4 + (8 - kids).max(0));
            if kids_get >= kids {
                return t;
            }
            kids -= kids_get;
            adults -= adults_get;
            t += 5;
        }
    }
}
*/

impl Solution {
    pub fn candy_distribution(num_adults: i32, num_children: i32) -> i32 {
        let kids = num_children + 1;
        let bags = ((kids + 7) / 8).min((kids + num_adults + 11) / 12);
        5 * (bags - 1)
    }
}
