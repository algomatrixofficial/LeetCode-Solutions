/*
Brute Force

class Solution {
public:
    ListNode* deleteMiddle(ListNode* head) {
        if (head->next == nullptr) return nullptr;
        vector<ListNode*> nodes;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) nodes.push_back(curr);
        int mid = nodes.size() / 2;
        nodes[mid - 1]->next = nodes[mid]->next;
        return head;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode* deleteMiddle(ListNode* head) {
        if (head->next == nullptr) return nullptr;
        int n = 0;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) n++;
        ListNode* curr = head;
        for (int i = 0; i < n / 2 - 1; i++) curr = curr->next;
        curr->next = curr->next->next;
        return head;
    }
};
*/

class Solution {
public:
    ListNode* deleteMiddle(ListNode* head) {
        if (head->next == nullptr) return nullptr;
        ListNode* slow = head;
        ListNode* fast = head->next->next;
        while (fast != nullptr && fast->next != nullptr) {
            slow = slow->next;
            fast = fast->next->next;
        }
        slow->next = slow->next->next;
        return head;
    }
};