/*
Brute Force

impl Solution {
    pub fn remove_nth_from_end(head: Option<Box<ListNode>>, n: i32) -> Option<Box<ListNode>> {
        let mut head = head;
        let mut count = 0;
        let mut curr = &head;
        while let Some(node) = curr {
            count += 1;
            curr = &node.next;
        }
        if count == n {
            return head.unwrap().next;
        }
        let mut curr = head.as_mut().unwrap();
        for _ in 0..count - n - 1 {
            curr = curr.next.as_mut().unwrap();
        }
        let removed = curr.next.take();
        curr.next = removed.unwrap().next;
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
        let mut steps = 0;
        let mut fast: &ListNode = &dummy;
        for _ in 0..n {
            fast = fast.next.as_ref().unwrap();
        }
        while let Some(next) = fast.next.as_ref() {
            fast = next;
            steps += 1;
        }
        let mut slow: &mut ListNode = &mut dummy;
        for _ in 0..steps {
            slow = slow.next.as_mut().unwrap();
        }
        let removed = slow.next.take();
        slow.next = removed.and_then(|node| node.next);
        dummy.next
    }
}
