/*
Brute Force

impl Solution {
    pub fn sort_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode::new(0));
        let mut curr = head;
        while let Some(mut node) = curr {
            curr = node.next.take();
            let mut prev = &mut dummy;
            while prev.next.is_some() && prev.next.as_ref().unwrap().val < node.val {
                prev = prev.next.as_mut().unwrap();
            }
            node.next = prev.next.take();
            prev.next = Some(node);
        }
        dummy.next
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn sort_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut values = Vec::new();
        let mut curr = head.as_ref();
        while let Some(node) = curr {
            values.push(node.val);
            curr = node.next.as_ref();
        }
        values.sort();
        let mut head = head;
        let mut curr = head.as_mut();
        let mut i = 0;
        while let Some(node) = curr {
            node.val = values[i];
            i += 1;
            curr = node.next.as_mut();
        }
        head
    }
}
*/

impl Solution {
    pub fn sort_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut len = 0;
        let mut curr = head.as_ref();
        while let Some(node) = curr {
            len += 1;
            curr = node.next.as_ref();
        }
        if len < 2 {
            return head;
        }
        let mut head = head;
        let mut middle = head.as_mut().unwrap();
        for _ in 0..(len - 1) / 2 {
            middle = middle.next.as_mut().unwrap();
        }
        let right = middle.next.take();
        let left = Self::sort_list(head);
        let right = Self::sort_list(right);
        Self::merge(left, right)
    }

    fn merge(mut left: Option<Box<ListNode>>, mut right: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode::new(0));
        let mut tail = &mut dummy;
        while left.is_some() && right.is_some() {
            let take_left = left.as_ref().unwrap().val <= right.as_ref().unwrap().val;
            let source = if take_left { &mut left } else { &mut right };
            let mut node = source.take().unwrap();
            *source = node.next.take();
            tail.next = Some(node);
            tail = tail.next.as_mut().unwrap();
        }
        tail.next = if left.is_some() { left } else { right };
        dummy.next
    }
}