"""
Brute Force

class Solution:
    def getIntersectionNode(self, headA: ListNode, headB: ListNode) -> Optional[ListNode]:
        seen = set()
        a = headA
        while a:
            seen.add(a)
            a = a.next
        b = headB
        while b:
            if b in seen:
                return b
            b = b.next
        return None
"""

"""
Better Approach

class Solution:
    def getIntersectionNode(self, headA: ListNode, headB: ListNode) -> Optional[ListNode]:
        def length(node):
            count = 0
            while node:
                count += 1
                node = node.next
            return count

        len_a, len_b = length(headA), length(headB)
        a, b = headA, headB
        while len_a > len_b:
            a = a.next
            len_a -= 1
        while len_b > len_a:
            b = b.next
            len_b -= 1
        while a is not b:
            a, b = a.next, b.next
        return a
"""

class Solution:
    def getIntersectionNode(self, headA: ListNode, headB: ListNode) -> Optional[ListNode]:
        a, b = headA, headB
        while a is not b:
            a = headB if a is None else a.next
            b = headA if b is None else b.next
        return a