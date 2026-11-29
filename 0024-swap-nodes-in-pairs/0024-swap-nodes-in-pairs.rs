/*
Brute Force

impl Solution {
    pub fn swap_pairs(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut v = Vec::new();
        let mut p = &head;
        while let Some(node) = p {
            v.push(node.val);
            p = &node.next;
        }
        let mut i = 0;
        while i + 1 < v.len() {
            v.swap(i, i + 1);
            i += 2;
        }
        let mut res = None;
        for &x in v.iter().rev() {
            let mut node = Box::new(ListNode::new(x));
            node.next = res;
            res = Some(node);
        }
        res
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn swap_pairs(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        match head {
            Some(mut first) => match first.next.take() {
                Some(mut second) => {
                    first.next = Self::swap_pairs(second.next.take());
                    second.next = Some(first);
                    Some(second)
                }
                None => Some(first),
            },
            None => None,
        }
    }
}
*/

impl Solution {
    pub fn swap_pairs(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode::new(0));
        let mut tail = &mut dummy;
        let mut rest = head;
        while let Some(mut first) = rest {
            rest = first.next.take();
            if let Some(mut second) = rest {
                rest = second.next.take();
                second.next = Some(first);
                tail.next = Some(second);
                tail = tail.next.as_mut().unwrap().next.as_mut().unwrap();
            } else {
                tail.next = Some(first);
                break;
            }
        }
        dummy.next
    }
}
