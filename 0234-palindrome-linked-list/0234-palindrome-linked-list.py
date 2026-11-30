"""
Brute Force

class Solution:
    def isPalindrome(self, head: Optional[ListNode]) -> bool:
        v = []
        while head:
            v.append(head.val)
            head = head.next
        return v == v[::-1]
"""

"""
Better Approach

class Solution:
    def isPalindrome(self, head: Optional[ListNode]) -> bool:
        st = []
        p = head
        while p:
            st.append(p.val)
            p = p.next
        p = head
        while p:
            if p.val != st.pop():
                return False
            p = p.next
        return True
"""

class Solution:
    def isPalindrome(self, head: Optional[ListNode]) -> bool:
        slow = fast = head
        while fast and fast.next:
            slow = slow.next
            fast = fast.next.next
        prev = None
        while slow:
            nxt = slow.next
            slow.next = prev
            prev = slow
            slow = nxt
        a, b = head, prev
        while b:
            if a.val != b.val:
                return False
            a, b = a.next, b.next
        return True
