/*
Brute Force

class Solution {
public:
    ListNode* reverseKGroup(ListNode* head, int k) {
        vector<int> v;
        for (ListNode* p = head; p; p = p->next) v.push_back(p->val);
        for (size_t i = 0; i + k <= v.size(); i += k) reverse(v.begin() + i, v.begin() + i + k);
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
    ListNode* reverseKGroup(ListNode* head, int k) {
        ListNode* p = head;
        for (int i = 0; i < k; i++) {
            if (!p) return head;
            p = p->next;
        }
        ListNode* prev = reverseKGroup(p, k);
        ListNode* cur = head;
        for (int i = 0; i < k; i++) {
            ListNode* nxt = cur->next;
            cur->next = prev;
            prev = cur;
            cur = nxt;
        }
        return prev;
    }
};
*/

class Solution {
public:
    ListNode* reverseKGroup(ListNode* head, int k) {
        ListNode dummy(0, head);
        ListNode* groupPrev = &dummy;
        while (true) {
            ListNode* kth = groupPrev;
            for (int i = 0; i < k && kth; i++) kth = kth->next;
            if (!kth) break;
            ListNode* groupNext = kth->next;
            ListNode* prev = groupNext;
            ListNode* cur = groupPrev->next;
            while (cur != groupNext) {
                ListNode* nxt = cur->next;
                cur->next = prev;
                prev = cur;
                cur = nxt;
            }
            ListNode* first = groupPrev->next;
            groupPrev->next = kth;
            groupPrev = first;
        }
        return dummy.next;
    }
};
