/*
Brute Force

class Solution {
public:
    ListNode* middleNode(ListNode* head) {
        vector<ListNode*> nodes;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) nodes.push_back(curr);
        return nodes[nodes.size() / 2];
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode* middleNode(ListNode* head) {
        int n = 0;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) n++;
        ListNode* curr = head;
        for (int i = 0; i < n / 2; i++) curr = curr->next;
        return curr;
    }
};
*/

class Solution {
public:
    ListNode* middleNode(ListNode* head) {
        ListNode* slow = head;
        ListNode* fast = head;
        while (fast != nullptr && fast->next != nullptr) {
            slow = slow->next;
            fast = fast->next->next;
        }
        return slow;
    }
};