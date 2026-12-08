"""
Brute Force

class Solution:
    def deleteDuplicates(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head:
            return None
        vals = [head.val]
        curr = head.next
        while curr:
            if curr.val != vals[-1]:
                vals.append(curr.val)
            curr = curr.next
        dummy = tail = ListNode(0)
        for val in vals:
            tail.next = ListNode(val)
            tail = tail.next
        return dummy.next
"""

"""
Better Approach

class Solution:
    def deleteDuplicates(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head or not head.next:
            return head
        head.next = self.deleteDuplicates(head.next)
        if head.val == head.next.val:
            head.next = head.next.next
        return head
"""

class Solution:
    def deleteDuplicates(self, head: Optional[ListNode]) -> Optional[ListNode]:
        curr = head
        while curr and curr.next:
            if curr.val == curr.next.val:
                curr.next = curr.next.next
            else:
                curr = curr.next
        return head