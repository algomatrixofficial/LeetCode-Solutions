/*
Brute Force

impl Solution {
    pub fn reverse_k_group(head: Option<Box<ListNode>>, k: i32) -> Option<Box<ListNode>> {
        let k = k as usize;
        let mut v = Vec::new();
        let mut p = &head;
        while let Some(node) = p {
            v.push(node.val);
            p = &node.next;
        }
        let mut i = 0;
        while i + k <= v.len() {
            v[i..i + k].reverse();
            i += k;
        }
        let mut res = None;
        for &x in v.iter().rev() {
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
    pub fn reverse_k_group(head: Option<Box<ListNode>>, k: i32) -> Option<Box<ListNode>> {
        let mut p = &head;
        for _ in 0..k {
            match p {
                Some(node) => p = &node.next,
                None => return head,
            }
        }
        let mut cur = head;
        let mut nodes = Vec::new();
        for _ in 0..k {
            let mut node = cur.unwrap();
            cur = node.next.take();
            nodes.push(node);
        }
        let mut prev = Self::reverse_k_group(cur, k);
        for mut node in nodes {
            node.next = prev;
            prev = Some(node);
        }
        prev
    }
}
*/

impl Solution {
    pub fn reverse_k_group(head: Option<Box<ListNode>>, k: i32) -> Option<Box<ListNode>> {
        let k = k as usize;
        let mut dummy = Box::new(ListNode::new(0));
        let mut tail = &mut dummy;
        let mut rest = head;
        loop {
            let mut count = 0;
            let mut p = &rest;
            while let Some(node) = p {
                count += 1;
                if count == k {
                    break;
                }
                p = &node.next;
            }
            if count < k {
                tail.next = rest;
                break;
            }
            let mut group: Option<Box<ListNode>> = None;
            for _ in 0..k {
                let mut node = rest.unwrap();
                rest = node.next.take();
                node.next = group;
                group = Some(node);
            }
            tail.next = group;
            for _ in 0..k {
                tail = tail.next.as_mut().unwrap();
            }
        }
        dummy.next
    }
}
