"""
Brute Force

class Solution:
    def reverseList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        v = []
        p = head
        while p:
            v.append(p.val)
            p = p.next
        p = head
        for x in reversed(v):
            p.val = x
            p = p.next
        return head
"""

"""
Better Approach

class Solution:
    def reverseList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head or not head.next:
            return head
        rest = self.reverseList(head.next)
        head.next.next = head
        head.next = None
        return rest
"""

class Solution:
    def reverseList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        prev = None
        while head:
            nxt = head.next
            head.next = prev
            prev = head
            head = nxt
        return prev
