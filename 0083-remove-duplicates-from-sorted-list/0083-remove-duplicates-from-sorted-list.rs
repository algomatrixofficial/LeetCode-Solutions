/*
Brute Force

impl Solution {
    pub fn delete_duplicates(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut vals: Vec<i32> = Vec::new();
        let mut curr = head.as_ref();
        while let Some(node) = curr {
            if vals.last() != Some(&node.val) {
                vals.push(node.val);
            }
            curr = node.next.as_ref();
        }
        let mut result = None;
        for &val in vals.iter().rev() {
            result = Some(Box::new(ListNode { val, next: result }));
        }
        result
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn delete_duplicates(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        match head {
            None => None,
            Some(mut node) => {
                node.next = Self::delete_duplicates(node.next.take());
                if node.next.is_some() && node.next.as_ref().unwrap().val == node.val {
                    node.next = node.next.take().unwrap().next;
                }
                Some(node)
            }
        }
    }
}
*/

impl Solution {
    pub fn delete_duplicates(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut head = head;
        let mut curr = head.as_mut();
        while let Some(node) = curr {
            while node.next.is_some() && node.next.as_ref().unwrap().val == node.val {
                node.next = node.next.take().unwrap().next;
            }
            curr = node.next.as_mut();
        }
        head
    }
}