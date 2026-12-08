/*
Brute Force

impl Solution {
    pub fn rotate_right(head: Option<Box<ListNode>>, k: i32) -> Option<Box<ListNode>> {
        let mut head = head;
        if head.is_none() || head.as_ref().unwrap().next.is_none() {
            return head;
        }
        for _ in 0..k {
            let mut prev = head.as_mut().unwrap();
            while prev.next.as_ref().unwrap().next.is_some() {
                prev = prev.next.as_mut().unwrap();
            }
            let mut last = prev.next.take().unwrap();
            last.next = head;
            head = Some(last);
        }
        head
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn rotate_right(head: Option<Box<ListNode>>, k: i32) -> Option<Box<ListNode>> {
        let mut head = head;
        if head.is_none() || head.as_ref().unwrap().next.is_none() {
            return head;
        }
        let mut n = 0;
        let mut curr = head.as_ref();
        while let Some(node) = curr {
            n += 1;
            curr = node.next.as_ref();
        }
        for _ in 0..(k % n) {
            let mut prev = head.as_mut().unwrap();
            while prev.next.as_ref().unwrap().next.is_some() {
                prev = prev.next.as_mut().unwrap();
            }
            let mut last = prev.next.take().unwrap();
            last.next = head;
            head = Some(last);
        }
        head
    }
}
*/

impl Solution {
    pub fn rotate_right(head: Option<Box<ListNode>>, k: i32) -> Option<Box<ListNode>> {
        if head.is_none() || head.as_ref().unwrap().next.is_none() {
            return head;
        }
        let mut len = 0;
        let mut curr = head.as_ref();
        while let Some(node) = curr {
            len += 1;
            curr = node.next.as_ref();
        }
        let k = k % len;
        if k == 0 {
            return head;
        }
        let mut head = head;
        let mut new_tail = head.as_mut().unwrap();
        for _ in 0..(len - k - 1) {
            new_tail = new_tail.next.as_mut().unwrap();
        }
        let mut new_head = new_tail.next.take();
        let mut tail = new_head.as_mut().unwrap();
        while tail.next.is_some() {
            tail = tail.next.as_mut().unwrap();
        }
        tail.next = head;
        new_head
    }
}