/*
Brute Force

impl Solution {
    pub fn merge_k_lists(lists: Vec<Option<Box<ListNode>>>) -> Option<Box<ListNode>> {
        let mut values = Vec::new();
        for head in &lists {
            let mut curr = head;
            while let Some(node) = curr {
                values.push(node.val);
                curr = &node.next;
            }
        }
        values.sort();
        let mut result = None;
        for &val in values.iter().rev() {
            let mut node = Box::new(ListNode::new(val));
            node.next = result;
            result = Some(node);
        }
        result
    }
}
*/

/*
Better Approach

impl Solution {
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

    pub fn merge_k_lists(lists: Vec<Option<Box<ListNode>>>) -> Option<Box<ListNode>> {
        let mut result = None;
        for head in lists {
            result = Self::merge_two(result, head);
        }
        result
    }
}
*/

use std::cmp::Ordering;
use std::collections::BinaryHeap;

struct Item(Box<ListNode>);

impl PartialEq for Item {
    fn eq(&self, other: &Self) -> bool {
        self.0.val == other.0.val
    }
}

impl Eq for Item {}

impl PartialOrd for Item {
    fn partial_cmp(&self, other: &Self) -> Option<Ordering> {
        Some(self.cmp(other))
    }
}

impl Ord for Item {
    fn cmp(&self, other: &Self) -> Ordering {
        other.0.val.cmp(&self.0.val)
    }
}

impl Solution {
    pub fn merge_k_lists(lists: Vec<Option<Box<ListNode>>>) -> Option<Box<ListNode>> {
        let mut heap = BinaryHeap::new();
        for head in lists.into_iter().flatten() {
            heap.push(Item(head));
        }
        let mut dummy = Box::new(ListNode::new(0));
        let mut tail = &mut dummy;
        while let Some(Item(mut smallest)) = heap.pop() {
            if let Some(next) = smallest.next.take() {
                heap.push(Item(next));
            }
            tail.next = Some(smallest);
            tail = tail.next.as_mut().unwrap();
        }
        dummy.next
    }
}
