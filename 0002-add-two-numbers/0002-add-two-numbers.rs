/*
Brute Force

impl Solution {
    pub fn add_two_numbers(l1: Option<Box<ListNode>>, l2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut a = Vec::new();
        let mut b = Vec::new();
        let mut p = &l1;
        while let Some(node) = p {
            a.push(node.val);
            p = &node.next;
        }
        let mut p = &l2;
        while let Some(node) = p {
            b.push(node.val);
            p = &node.next;
        }
        let mut sum = Vec::new();
        let mut carry = 0;
        for i in 0..a.len().max(b.len()) {
            let s = carry + a.get(i).copied().unwrap_or(0) + b.get(i).copied().unwrap_or(0);
            sum.push(s % 10);
            carry = s / 10;
        }
        if carry > 0 {
            sum.push(carry);
        }
        let mut head = None;
        for &d in sum.iter().rev() {
            let mut node = Box::new(ListNode::new(d));
            node.next = head;
            head = Some(node);
        }
        head
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn add_two_numbers(l1: Option<Box<ListNode>>, l2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        Self::add(l1, l2, 0)
    }

    fn add(a: Option<Box<ListNode>>, b: Option<Box<ListNode>>, carry: i32) -> Option<Box<ListNode>> {
        if a.is_none() && b.is_none() && carry == 0 {
            return None;
        }
        let (av, an) = match a {
            Some(n) => (n.val, n.next),
            None => (0, None),
        };
        let (bv, bn) = match b {
            Some(n) => (n.val, n.next),
            None => (0, None),
        };
        let s = av + bv + carry;
        let mut node = Box::new(ListNode::new(s % 10));
        node.next = Self::add(an, bn, s / 10);
        Some(node)
    }
}
*/

impl Solution {
    pub fn add_two_numbers(l1: Option<Box<ListNode>>, l2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut dummy = Box::new(ListNode::new(0));
        let mut cur = &mut dummy;
        let (mut p, mut q) = (l1, l2);
        let mut carry = 0;
        while p.is_some() || q.is_some() || carry != 0 {
            let mut s = carry;
            if let Some(node) = p {
                s += node.val;
                p = node.next;
            }
            if let Some(node) = q {
                s += node.val;
                q = node.next;
            }
            carry = s / 10;
            cur.next = Some(Box::new(ListNode::new(s % 10)));
            cur = cur.next.as_mut().unwrap();
        }
        dummy.next
    }
}
