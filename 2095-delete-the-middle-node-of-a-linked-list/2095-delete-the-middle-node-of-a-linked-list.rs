/*
Brute Force

impl Solution {
    pub fn delete_middle(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut nodes: Vec<Box<ListNode>> = Vec::new();
        let mut curr = head;
        while let Some(mut node) = curr {
            curr = node.next.take();
            nodes.push(node);
        }
        let mid = nodes.len() / 2;
        nodes.remove(mid);
        let mut result = None;
        while let Some(mut node) = nodes.pop() {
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
    pub fn delete_middle(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut n = 0;
        let mut curr = head.as_ref();
        while let Some(node) = curr {
            n += 1;
            curr = node.next.as_ref();
        }
        if n == 1 {
            return None;
        }
        let mut head = head;
        let mut node = head.as_mut().unwrap();
        for _ in 0..n / 2 - 1 {
            node = node.next.as_mut().unwrap();
        }
        let removed = node.next.take();
        node.next = removed.and_then(|r| r.next);
        head
    }
}
*/

impl Solution {
    pub fn delete_middle(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut head = head;
        if head.as_ref().unwrap().next.is_none() {
            return None;
        }
        let mut slow: *mut ListNode = head.as_deref_mut().unwrap();
        let next_next = |node: &ListNode| -> *const ListNode {
            node.next.as_ref().unwrap().next.as_deref().map_or(std::ptr::null(), |n| n as *const ListNode)
        };
        let mut fast: *const ListNode = next_next(head.as_deref().unwrap());
        unsafe {
            while !fast.is_null() && (*fast).next.is_some() {
                slow = (*slow).next.as_deref_mut().unwrap();
                fast = next_next(&*fast);
            }
            let removed = (*slow).next.take();
            (*slow).next = removed.and_then(|r| r.next);
        }
        head
    }
}