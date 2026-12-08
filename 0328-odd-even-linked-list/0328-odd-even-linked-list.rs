/*
Brute Force

impl Solution {
    pub fn odd_even_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let (mut odds, mut evens) = (Vec::new(), Vec::new());
        let mut curr = head.as_ref();
        let mut index = 1;
        while let Some(node) = curr {
            if index % 2 == 1 { odds.push(node.val) } else { evens.push(node.val) }
            index += 1;
            curr = node.next.as_ref();
        }
        odds.extend(evens);
        let mut head = head;
        let mut curr = head.as_mut();
        let mut i = 0;
        while let Some(node) = curr {
            node.val = odds[i];
            i += 1;
            curr = node.next.as_mut();
        }
        head
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn odd_even_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let (mut odds, mut evens): (Vec<Box<ListNode>>, Vec<Box<ListNode>>) = (Vec::new(), Vec::new());
        let mut curr = head;
        let mut index = 1;
        while let Some(mut node) = curr {
            curr = node.next.take();
            if index % 2 == 1 { odds.push(node) } else { evens.push(node) }
            index += 1;
        }
        odds.extend(evens);
        let mut result = None;
        while let Some(mut node) = odds.pop() {
            node.next = result;
            result = Some(node);
        }
        result
    }
}
*/

impl Solution {
    pub fn odd_even_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
        let mut odd_dummy = Box::new(ListNode::new(0));
        let mut even_dummy = Box::new(ListNode::new(0));
        let mut odd = &mut odd_dummy;
        let mut even = &mut even_dummy;
        let mut curr = head;
        let mut is_odd = true;
        while let Some(mut node) = curr {
            curr = node.next.take();
            if is_odd {
                odd.next = Some(node);
                odd = odd.next.as_mut().unwrap();
            } else {
                even.next = Some(node);
                even = even.next.as_mut().unwrap();
            }
            is_odd = !is_odd;
        }
        odd.next = even_dummy.next;
        odd_dummy.next
    }
}