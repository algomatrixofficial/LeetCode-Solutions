"""
Brute Force

class Solution:
    def oddEvenList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head:
            return head
        values = []
        curr = head
        while curr and curr.next:
            values.append(curr.val)
            curr = curr.next.next
        if curr:
            values.append(curr.val)
        curr = head.next
        while curr and curr.next:
            values.append(curr.val)
            curr = curr.next.next
        if curr:
            values.append(curr.val)
        curr, i = head, 0
        while curr:
            curr.val = values[i]
            i += 1
            curr = curr.next
        return head
"""

"""
Better Approach

class Solution:
    def oddEvenList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head:
            return head
        odds, evens = [], []
        curr, index = head, 1
        while curr:
            if index % 2 == 1:
                odds.append(curr)
            else:
                evens.append(curr)
            curr = curr.next
            index += 1
        nodes = odds + evens
        for i in range(len(nodes) - 1):
            nodes[i].next = nodes[i + 1]
        nodes[-1].next = None
        return nodes[0]
"""

class Solution:
    def oddEvenList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head or not head.next:
            return head
        odd, even = head, head.next
        even_head = even
        while even and even.next:
            odd.next = even.next
            odd = odd.next
            even.next = odd.next
            even = even.next
        odd.next = even_head
        return head