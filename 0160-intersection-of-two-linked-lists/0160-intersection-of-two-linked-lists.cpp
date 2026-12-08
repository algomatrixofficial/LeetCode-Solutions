/*
Brute Force

class Solution {
public:
    ListNode *getIntersectionNode(ListNode *headA, ListNode *headB) {
        unordered_set<ListNode*> seen;
        for (ListNode* a = headA; a != nullptr; a = a->next) seen.insert(a);
        for (ListNode* b = headB; b != nullptr; b = b->next)
            if (seen.count(b)) return b;
        return nullptr;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode *getIntersectionNode(ListNode *headA, ListNode *headB) {
        int lenA = length(headA), lenB = length(headB);
        ListNode* a = headA;
        ListNode* b = headB;
        while (lenA > lenB) { a = a->next; lenA--; }
        while (lenB > lenA) { b = b->next; lenB--; }
        while (a != b) {
            a = a->next;
            b = b->next;
        }
        return a;
    }

    int length(ListNode* node) {
        int count = 0;
        for (; node != nullptr; node = node->next) count++;
        return count;
    }
};
*/

class Solution {
public:
    ListNode *getIntersectionNode(ListNode *headA, ListNode *headB) {
        ListNode* a = headA;
        ListNode* b = headB;
        while (a != b) {
            a = a == nullptr ? headB : a->next;
            b = b == nullptr ? headA : b->next;
        }
        return a;
    }
};