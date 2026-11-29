/*
Brute Force

impl Solution {
    pub fn merge_two_lists(list1: Option<Box<ListNode>>, list2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut v = Vec::new();
        let mut p = &list1;
        while let Some(node) = p {
            v.push(node.val);
            p = &node.next;
        }
        let mut p = &list2;
        while let Some(node) = p {
            v.push(node.val);
            p = &node.next;
        }
        v.sort();
        let mut head = None;
        for &x in v.iter().rev() {
            let mut node = Box::new(ListNode::new(x));
            node.next = head;
            head = Some(node);
        }
        head
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn merge_two_lists(list1: Option<Box<ListNode>>, list2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        match (list1, list2) {
            (None, b) => b,
            (a, None) => a,
            (Some(mut a), Some(mut b)) => {
                if a.val <= b.val {
                    a.next = Self::merge_two_lists(a.next.take(), Some(b));
                    Some(a)
                } else {
                    b.next = Self::merge_two_lists(Some(a), b.next.take());
                    Some(b)
                }
            }
        }
    }
}
*/

impl Solution {
    pub fn merge_two_lists(list1: Option<Box<ListNode>>, list2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode::new(0));
        let mut cur = &mut dummy;
        let (mut a, mut b) = (list1, list2);
        while a.is_some() && b.is_some() {
            let take_a = a.as_ref().unwrap().val <= b.as_ref().unwrap().val;
            let src = if take_a { &mut a } else { &mut b };
            let mut node = src.take().unwrap();
            *src = node.next.take();
            cur.next = Some(node);
            cur = cur.next.as_mut().unwrap();
        }
        cur.next = if a.is_some() { a } else { b };
        dummy.next
    }
}
