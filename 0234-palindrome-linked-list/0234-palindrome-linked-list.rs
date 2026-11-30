/*
Brute Force

impl Solution {
    pub fn is_palindrome(head: Option<Box<ListNode>>) -> bool {
        let mut v = Vec::new();
        let mut p = &head;
        while let Some(node) = p {
            v.push(node.val);
            p = &node.next;
        }
        let r: Vec<i32> = v.iter().rev().cloned().collect();
        v == r
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn is_palindrome(head: Option<Box<ListNode>>) -> bool {
        let mut st = Vec::new();
        let mut p = &head;
        while let Some(node) = p {
            st.push(node.val);
            p = &node.next;
        }
        let mut p = &head;
        while let Some(node) = p {
            if node.val != st.pop().unwrap() {
                return false;
            }
            p = &node.next;
        }
        true
    }
}
*/

impl Solution {
    pub fn is_palindrome(head: Option<Box<ListNode>>) -> bool {
        let mut len = 0;
        let mut p = &head;
        while let Some(node) = p {
            len += 1;
            p = &node.next;
        }
        let mut head = head;
        let mut first_half: Option<Box<ListNode>> = None;
        for _ in 0..len / 2 {
            let mut node = head.unwrap();
            head = node.next.take();
            node.next = first_half;
            first_half = Some(node);
        }
        if len % 2 == 1 {
            head = head.unwrap().next;
        }
        let (mut a, mut b) = (&first_half, &head);
        while let (Some(x), Some(y)) = (a, b) {
            if x.val != y.val {
                return false;
            }
            a = &x.next;
            b = &y.next;
        }
        true
    }
}
