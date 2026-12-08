/*
Brute Force

impl Solution {
    pub fn middle_node(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut nodes = Vec::new();
        let mut curr = head.as_ref();
        while let Some(node) = curr {
            nodes.push(node);
            curr = node.next.as_ref();
        }
        Some(nodes[nodes.len() / 2].clone())
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn middle_node(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut n = 0;
        let mut curr = head.as_ref();
        while let Some(node) = curr {
            n += 1;
            curr = node.next.as_ref();
        }
        let mut curr = head;
        for _ in 0..n / 2 {
            curr = curr.unwrap().next;
        }
        curr
    }
}
*/

impl Solution {
    pub fn middle_node(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut slow = &head;
        let mut fast = &head;
        while fast.is_some() && fast.as_ref().unwrap().next.is_some() {
            slow = &slow.as_ref().unwrap().next;
            fast = &fast.as_ref().unwrap().next.as_ref().unwrap().next;
        }
        slow.clone()
    }
}