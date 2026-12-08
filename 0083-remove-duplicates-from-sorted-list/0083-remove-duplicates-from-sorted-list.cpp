/*
Brute Force

class Solution {
public:
    ListNode* deleteDuplicates(ListNode* head) {
        if (head == nullptr) return nullptr;
        vector<int> vals = {head->val};
        for (ListNode* curr = head->next; curr != nullptr; curr = curr->next)
            if (curr->val != vals.back()) vals.push_back(curr->val);
        ListNode dummy(0);
        ListNode* tail = &dummy;
        for (int val : vals) {
            tail->next = new ListNode(val);
            tail = tail->next;
        }
        return dummy.next;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode* deleteDuplicates(ListNode* head) {
        if (head == nullptr || head->next == nullptr) return head;
        head->next = deleteDuplicates(head->next);
        if (head->val == head->next->val) head->next = head->next->next;
        return head;
    }
};
*/

class Solution {
public:
    ListNode* deleteDuplicates(ListNode* head) {
        ListNode* curr = head;
        while (curr != nullptr && curr->next != nullptr) {
            if (curr->val == curr->next->val) curr->next = curr->next->next;
            else curr = curr->next;
        }
        return head;
    }
};