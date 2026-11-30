/*
Brute Force

class Solution {
  bool isPalindrome(ListNode? head) {
    List<int> v = [];
    for (var p = head; p != null; p = p.next) v.add(p.val);
    for (int i = 0, j = v.length - 1; i < j; i++, j--) {
      if (v[i] != v[j]) return false;
    }
    return true;
  }
}
*/

/*
Better Approach

class Solution {
  bool isPalindrome(ListNode? head) {
    List<int> st = [];
    for (var p = head; p != null; p = p.next) st.add(p.val);
    for (var p = head; p != null; p = p.next) {
      if (p.val != st.removeLast()) return false;
    }
    return true;
  }
}
*/

class Solution {
  bool isPalindrome(ListNode? head) {
    ListNode? slow = head, fast = head;
    while (fast != null && fast.next != null) {
      slow = slow!.next;
      fast = fast.next!.next;
    }
    ListNode? prev;
    while (slow != null) {
      ListNode? nxt = slow.next;
      slow.next = prev;
      prev = slow;
      slow = nxt;
    }
    ListNode? a = head, b = prev;
    while (b != null) {
      if (a!.val != b.val) return false;
      a = a.next;
      b = b.next;
    }
    return true;
  }
}
