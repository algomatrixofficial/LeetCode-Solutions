"""
Brute Force

class Solution:
    def swapPairs(self, head: Optional[ListNode]) -> Optional[ListNode]:
        v = []
        p = head
        while p:
            v.append(p.val)
            p = p.next
        for i in range(0, len(v) - 1, 2):
            v[i], v[i + 1] = v[i + 1], v[i]
        p = head
        for x in v:
            p.val = x
            p = p.next
        return head
"""

"""
Better Approach

class Solution:
    def swapPairs(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head or not head.next:
            return head
        second = head.next
        head.next = self.swapPairs(second.next)
        second.next = head
        return second
"""

class Solution:
    def swapPairs(self, head: Optional[ListNode]) -> Optional[ListNode]:
        dummy = ListNode(0, head)
        prev = dummy
        while prev.next and prev.next.next:
            a = prev.next
            b = a.next
            a.next = b.next
            b.next = a
            prev.next = b
            prev = a
        return dummy.next
