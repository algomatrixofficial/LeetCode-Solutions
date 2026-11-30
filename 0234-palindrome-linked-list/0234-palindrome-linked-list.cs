/*
Brute Force

public class Solution {
    public bool IsPalindrome(ListNode head) {
        var v = new List<int>();
        for (var p = head; p != null; p = p.next) v.Add(p.val);
        for (int i = 0, j = v.Count - 1; i < j; i++, j--) if (v[i] != v[j]) return false;
        return true;
    }
}
*/

/*
Better Approach

public class Solution {
    public bool IsPalindrome(ListNode head) {
        var st = new Stack<int>();
        for (var p = head; p != null; p = p.next) st.Push(p.val);
        for (var p = head; p != null; p = p.next) if (p.val != st.Pop()) return false;
        return true;
    }
}
*/

public class Solution {
    public bool IsPalindrome(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        ListNode prev = null;
        while (slow != null) {
            var nxt = slow.next;
            slow.next = prev;
            prev = slow;
            slow = nxt;
        }
        for (ListNode a = head, b = prev; b != null; a = a.next, b = b.next) if (a.val != b.val) return false;
        return true;
    }
}
