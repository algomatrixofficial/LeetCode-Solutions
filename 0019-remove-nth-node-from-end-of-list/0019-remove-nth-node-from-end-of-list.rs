/*
Brute Force

impl Solution {
    pub fn remove_nth_from_end(head: Option<Box<ListNode>>, n: i32) -> Option<Box<ListNode>> {
        let mut count = 0;
        let mut curr = head.as_ref();
        while let Some(node) = curr {
            count += 1;
            curr = node.next.as_ref();
        }
        if count == n {
            return head.unwrap().next;
        }
        let mut head = head;
        let mut node = head.as_mut().unwrap();
        for _ in 0..(count - n - 1) {
            node = node.next.as_mut().unwrap();
        }
        let removed = node.next.take();
        node.next = removed.and_then(|r| r.next);
        head
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn remove_nth_from_end(head: Option<Box<ListNode>>, n: i32) -> Option<Box<ListNode>> {
        let mut nodes: Vec<Box<ListNode>> = Vec::new();
        let mut curr = head;
        while let Some(mut node) = curr {
            curr = node.next.take();
            nodes.push(node);
        }
        let index = nodes.len() - n as usize;
        nodes.remove(index);
        let mut result = None;
        while let Some(mut node) = nodes.pop() {
            node.next = result;
            result = Some(node);
        }
        result
    }
}
*/

impl Solution {
    pub fn remove_nth_from_end(head: Option<Box<ListNode>>, n: i32) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode { val: 0, next: head });
        let mut fast: *const ListNode = &*dummy;
        let mut slow: *mut ListNode = &mut *dummy;
        unsafe {
            for _ in 0..n {
                fast = (*fast).next.as_deref().unwrap();
            }
            while let Some(next) = (*fast).next.as_deref() {
                fast = next;
                slow = (*slow).next.as_deref_mut().unwrap();
            }
            let removed = (*slow).next.take();
            (*slow).next = removed.and_then(|r| r.next);
        }
        dummy.next
    }
}