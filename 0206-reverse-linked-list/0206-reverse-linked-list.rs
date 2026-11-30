/*
Brute Force

impl Solution {
    pub fn reverse_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut v = Vec::new();
        let mut p = &head;
        while let Some(node) = p {
            v.push(node.val);
            p = &node.next;
        }
        let mut res = None;
        for &x in v.iter() {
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
    pub fn reverse_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        fn go(cur: Option<Box<ListNode>>, prev: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
            match cur {
                None => prev,
                Some(mut node) => {
                    let nxt = node.next.take();
                    node.next = prev;
                    go(nxt, Some(node))
                }
            }
        }
        go(head, None)
    }
}
*/

impl Solution {
    pub fn reverse_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut prev = None;
        let mut cur = head;
        while let Some(mut node) = cur {
            cur = node.next.take();
            node.next = prev;
            prev = Some(node);
        }
        prev
    }
}
