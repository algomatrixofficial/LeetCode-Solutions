/*
Brute Force

impl Solution {
    pub fn remove_elements(head: Option<Box<ListNode>>, val: i32) -> Option<Box<ListNode>> {
        let mut v = Vec::new();
        let mut p = &head;
        while let Some(node) = p {
            if node.val != val {
                v.push(node.val);
            }
            p = &node.next;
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
    pub fn remove_elements(head: Option<Box<ListNode>>, val: i32) -> Option<Box<ListNode>> {
        match head {
            None => None,
            Some(mut node) => {
                node.next = Self::remove_elements(node.next.take(), val);
                if node.val == val { node.next.take() } else { Some(node) }
            }
        }
    }
}
*/

impl Solution {
    pub fn remove_elements(head: Option<Box<ListNode>>, val: i32) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode { val: 0, next: head });
        let mut cur = &mut dummy;
        while cur.next.is_some() {
            if cur.next.as_ref().unwrap().val == val {
                let nxt = cur.next.as_mut().unwrap().next.take();
                cur.next = nxt;
            } else {
                cur = cur.next.as_mut().unwrap();
            }
        }
        dummy.next
    }
}
