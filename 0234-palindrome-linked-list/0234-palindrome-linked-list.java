/*
Brute Force

class Solution {
    public boolean isPalindrome(ListNode head) {
        List<Integer> v = new ArrayList<>();
        for (ListNode p = head; p != null; p = p.next) v.add(p.val);
        for (int i = 0, j = v.size() - 1; i < j; i++, j--) {
            if (!v.get(i).equals(v.get(j))) return false;
        }
        return true;
    }
}
*/

/*
Better Approach

class Solution {
    public boolean isPalindrome(ListNode head) {
        Deque<Integer> st = new ArrayDeque<>();
        for (ListNode p = head; p != null; p = p.next) st.push(p.val);
        for (ListNode p = head; p != null; p = p.next) {
            if (p.val != st.pop()) return false;
        }
        return true;
    }
}
*/

class Solution {
    public boolean isPalindrome(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        ListNode prev = null;
        while (slow != null) {
            ListNode nxt = slow.next;
            slow.next = prev;
            prev = slow;
            slow = nxt;
        }
        for (ListNode a = head, b = prev; b != null; a = a.next, b = b.next) {
            if (a.val != b.val) return false;
        }
        return true;
    }
}
