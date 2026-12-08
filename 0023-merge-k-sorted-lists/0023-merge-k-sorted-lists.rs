/*
Brute Force

impl Solution {
    pub fn merge_k_lists(lists: Vec<Option<Box<ListNode>>>) -> Option<Box<ListNode>> {
        let mut values = Vec::new();
        for head in &lists {
            let mut curr = head.as_ref();
            while let Some(node) = curr {
                values.push(node.val);
                curr = node.next.as_ref();
            }
        }
        values.sort();
        let mut result = None;
        for &val in values.iter().rev() {
            result = Some(Box::new(ListNode { val, next: result }));
        }
        result
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn merge_k_lists(lists: Vec<Option<Box<ListNode>>>) -> Option<Box<ListNode>> {
        let mut result = None;
        for head in lists {
            result = Self::merge_two(result, head);
        }
        result
    }

    fn merge_two(mut first: Option<Box<ListNode>>, mut second: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode::new(0));
        let mut tail = &mut dummy;
        while first.is_some() && second.is_some() {
            let take_first = first.as_ref().unwrap().val <= second.as_ref().unwrap().val;
            let source = if take_first { &mut first } else { &mut second };
            let mut node = source.take().unwrap();
            *source = node.next.take();
            tail.next = Some(node);
            tail = tail.next.as_mut().unwrap();
        }
        tail.next = if first.is_some() { first } else { second };
        dummy.next
    }
}
*/

use std::cmp::Reverse;
use std::collections::BinaryHeap;

impl Solution {
    pub fn merge_k_lists(lists: Vec<Option<Box<ListNode>>>) -> Option<Box<ListNode>> {
        let mut lists = lists;
        let mut heap = BinaryHeap::new();
        for (i, head) in lists.iter().enumerate() {
            if let Some(node) = head {
                heap.push(Reverse((node.val, i)));
            }
        }
        let mut dummy = Box::new(ListNode::new(0));
        let mut tail = &mut dummy;
        while let Some(Reverse((_, i))) = heap.pop() {
            let mut smallest = lists[i].take().unwrap();
            lists[i] = smallest.next.take();
            if let Some(next) = &lists[i] {
                heap.push(Reverse((next.val, i)));
            }
            tail.next = Some(smallest);
            tail = tail.next.as_mut().unwrap();
        }
        dummy.next
    }
}