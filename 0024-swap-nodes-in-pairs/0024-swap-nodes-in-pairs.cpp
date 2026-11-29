/*
Brute Force

class Solution {
public:
    ListNode* swapPairs(ListNode* head) {
        vector<int> v;
        for (ListNode* p = head; p; p = p->next) v.push_back(p->val);
        for (size_t i = 0; i + 1 < v.size(); i += 2) swap(v[i], v[i + 1]);
        ListNode* p = head;
        for (int x : v) {
            p->val = x;
            p = p->next;
        }
        return head;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode* swapPairs(ListNode* head) {
        if (!head || !head->next) return head;
        ListNode* second = head->next;
        head->next = swapPairs(second->next);
        second->next = head;
        return second;
    }
};
*/

class Solution {
public:
    ListNode* swapPairs(ListNode* head) {
        ListNode dummy(0, head);
        ListNode* prev = &dummy;
        while (prev->next && prev->next->next) {
            ListNode* a = prev->next;
            ListNode* b = a->next;
            a->next = b->next;
            b->next = a;
            prev->next = b;
            prev = a;
        }
        return dummy.next;
    }
};
