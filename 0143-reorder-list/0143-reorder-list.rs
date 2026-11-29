/*
Brute Force

impl Solution {
    pub fn reorder_list(head: &mut Option<Box<ListNode>>) {
        let mut vals = Vec::new();
        let mut p = head.as_ref();
        while let Some(node) = p {
            vals.push(node.val);
            p = node.next.as_ref();
        }
        let mut order = Vec::new();
        let (mut i, mut j) = (0usize, vals.len());
        while i < j {
            order.push(vals[i]);
            i += 1;
            if i < j {
                j -= 1;
                order.push(vals[j]);
            }
        }
        let mut p = head.as_mut();
        for v in order {
            let node = p.unwrap();
            node.val = v;
            p = node.next.as_mut();
        }
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn reorder_list(head: &mut Option<Box<ListNode>>) {
        let mut nodes = Vec::new();
        let mut cur = head.take();
        while let Some(mut node) = cur {
            cur = node.next.take();
            nodes.push(node);
        }
        let mut deque: std::collections::VecDeque<Box<ListNode>> = nodes.into_iter().collect();
        let mut order = Vec::new();
        let mut front = true;
        while let Some(node) = if front { deque.pop_front() } else { deque.pop_back() } {
            order.push(node);
            front = !front;
        }
        let mut res: Option<Box<ListNode>> = None;
        for mut node in order.into_iter().rev() {
            node.next = res;
            res = Some(node);
        }
        *head = res;
    }
}
*/

impl Solution {
    pub fn reorder_list(head: &mut Option<Box<ListNode>>) {
        let mut len = 0;
        let mut p = head.as_ref();
        while let Some(node) = p {
            len += 1;
            p = node.next.as_ref();
        }
        if len < 3 {
            return;
        }
        let mut mid = head.as_mut().unwrap();
        for _ in 0..(len - 1) / 2 {
            mid = mid.next.as_mut().unwrap();
        }
        let mut second = mid.next.take();
        let mut rev: Option<Box<ListNode>> = None;
        while let Some(mut node) = second {
            second = node.next.take();
            node.next = rev;
            rev = Some(node);
        }
        let mut first = head.as_mut();
        while let Some(node) = first {
            if let Some(mut r) = rev {
                rev = r.next.take();
                r.next = node.next.take();
                node.next = Some(r);
                first = node.next.as_mut().unwrap().next.as_mut();
            } else {
                break;
            }
        }
    }
}
