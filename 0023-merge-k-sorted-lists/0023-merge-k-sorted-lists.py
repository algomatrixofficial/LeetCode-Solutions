"""
Brute Force

class Solution(object):
    def mergeKLists(self, lists):
        values = []
        for head in lists:
            curr = head
            while curr:
                values.append(curr.val)
                curr = curr.next
        values.sort()
        dummy = ListNode(0)
        tail = dummy
        for val in values:
            tail.next = ListNode(val)
            tail = tail.next
        return dummy.next
"""

"""
Better Approach

class Solution(object):
    def mergeKLists(self, lists):
        result = None
        for head in lists:
            result = self.mergeTwo(result, head)
        return result

    def mergeTwo(self, first, second):
        dummy = ListNode(0)
        tail = dummy
        while first and second:
            if first.val <= second.val:
                tail.next = first
                first = first.next
            else:
                tail.next = second
                second = second.next
            tail = tail.next
        tail.next = first if first else second
        return dummy.next
"""

import heapq

class Solution(object):
    def mergeKLists(self, lists):
        heap = []
        for i, head in enumerate(lists):
            if head:
                heapq.heappush(heap, (head.val, i, head))
        dummy = ListNode(0)
        tail = dummy
        while heap:
            _, i, smallest = heapq.heappop(heap)
            tail.next = smallest
            tail = tail.next
            if smallest.next:
                heapq.heappush(heap, (smallest.next.val, i, smallest.next))
        return dummy.next