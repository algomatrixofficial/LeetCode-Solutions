/*
Brute Force

class Solution {
public:
    ListNode* removeElements(ListNode* head, int val) {
        vector<int> v;
        for (ListNode* p = head; p; p = p->next)
            if (p->val != val) v.push_back(p->val);
        ListNode dummy(0);
        ListNode* cur = &dummy;
        for (int x : v) {
            cur->next = new ListNode(x);
            cur = cur->next;
        }
        return dummy.next;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode* removeElements(ListNode* head, int val) {
        if (!head) return nullptr;
        head->next = removeElements(head->next, val);
        return head->val == val ? head->next : head;
    }
};
*/

class Solution {
public:
    ListNode* removeElements(ListNode* head, int val) {
        ListNode dummy(0, head);
        ListNode* cur = &dummy;
        while (cur->next) {
            if (cur->next->val == val) cur->next = cur->next->next;
            else cur = cur->next;
        }
        return dummy.next;
    }
};
