"""
Brute Force

class Solution(object):
    def sortList(self, head):
        dummy = ListNode(0)
        curr = head
        while curr:
            nxt = curr.next
            prev = dummy
            while prev.next and prev.next.val < curr.val:
                prev = prev.next
            curr.next = prev.next
            prev.next = curr
            curr = nxt
        return dummy.next
"""

"""
Better Approach

class Solution(object):
    def sortList(self, head):
        values = []
        curr = head
        while curr:
            values.append(curr.val)
            curr = curr.next
        values.sort()
        curr, i = head, 0
        while curr:
            curr.val = values[i]
            i += 1
            curr = curr.next
        return head
"""

class Solution(object):
    def sortList(self, head):
        if not head or not head.next:
            return head
        middle = self.findMiddle(head)
        right = middle.next
        middle.next = None
        left = self.sortList(head)
        right = self.sortList(right)
        return self.merge(left, right)

    def findMiddle(self, head):
        slow, fast = head, head.next
        while fast and fast.next:
            slow = slow.next
            fast = fast.next.next
        return slow

    def merge(self, left, right):
        dummy = tail = ListNode(0)
        while left and right:
            if left.val <= right.val:
                tail.next = left
                left = left.next
            else:
                tail.next = right
                right = right.next
            tail = tail.next
        tail.next = left if left else right
        return dummy.next