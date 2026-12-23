/*
Brute Force

use std::rc::Rc;
use std::cell::RefCell;
impl Solution {
    pub fn all_possible_fbt(n: i32) -> Vec<Option<Rc<RefCell<TreeNode>>>> {
        if n % 2 == 0 {
            return vec![];
        }
        if n == 1 {
            return vec![Some(Rc::new(RefCell::new(TreeNode::new(0))))];
        }
        let mut res = vec![];
        for left in (1..n).step_by(2) {
            for l in Self::all_possible_fbt(left) {
                for r in Self::all_possible_fbt(n - 1 - left) {
                    let mut node = TreeNode::new(0);
                    node.left = l.clone();
                    node.right = r;
                    res.push(Some(Rc::new(RefCell::new(node))));
                }
            }
        }
        res
    }
}
*/

/*
Better Approach

use std::rc::Rc;
use std::cell::RefCell;
use std::collections::HashMap;
impl Solution {
    pub fn all_possible_fbt(n: i32) -> Vec<Option<Rc<RefCell<TreeNode>>>> {
        fn build(k: i32, memo: &mut HashMap<i32, Vec<Option<Rc<RefCell<TreeNode>>>>>) -> Vec<Option<Rc<RefCell<TreeNode>>>> {
            if k % 2 == 0 {
                return vec![];
            }
            if k == 1 {
                return vec![Some(Rc::new(RefCell::new(TreeNode::new(0))))];
            }
            if let Some(v) = memo.get(&k) {
                return v.clone();
            }
            let mut res = vec![];
            for left in (1..k).step_by(2) {
                let ls = build(left, memo);
                let rs = build(k - 1 - left, memo);
                for l in &ls {
                    for r in &rs {
                        let mut node = TreeNode::new(0);
                        node.left = l.clone();
                        node.right = r.clone();
                        res.push(Some(Rc::new(RefCell::new(node))));
                    }
                }
            }
            memo.insert(k, res.clone());
            res
        }
        build(n, &mut HashMap::new())
    }
}
*/

use std::rc::Rc;
use std::cell::RefCell;
impl Solution {
    pub fn all_possible_fbt(n: i32) -> Vec<Option<Rc<RefCell<TreeNode>>>> {
        if n % 2 == 0 {
            return vec![];
        }
        let n = n as usize;
        let mut dp: Vec<Vec<Option<Rc<RefCell<TreeNode>>>>> = vec![vec![]; n + 1];
        dp[1].push(Some(Rc::new(RefCell::new(TreeNode::new(0)))));
        for size in (3..=n).step_by(2) {
            let mut cur = vec![];
            for left in (1..size).step_by(2) {
                for l in &dp[left] {
                    for r in &dp[size - 1 - left] {
                        let mut node = TreeNode::new(0);
                        node.left = l.clone();
                        node.right = r.clone();
                        cur.push(Some(Rc::new(RefCell::new(node))));
                    }
                }
            }
            dp[size] = cur;
        }
        dp[n].clone()
    }
}
