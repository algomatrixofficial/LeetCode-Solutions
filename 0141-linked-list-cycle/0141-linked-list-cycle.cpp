/*
Brute Force

class Solution {
public:
    bool hasCycle(ListNode *head) {
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) {
            ListNode* check = head;
            while (true) {
                if (curr->next == check) return true;
                if (check == curr) break;
                check = check->next;
            }
        }
        return false;
    }
};
*/

/*
Better Approach

class Solution {
public:
    bool hasCycle(ListNode *head) {
        unordered_set<ListNode*> visited;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) {
            if (visited.count(curr)) return true;
            visited.insert(curr);
        }
        return false;
    }
};
*/

class Solution {
public:
    bool hasCycle(ListNode *head) {
        ListNode* slow = head;
        ListNode* fast = head;
        while (fast != nullptr && fast->next != nullptr) {
            slow = slow->next;
            fast = fast->next->next;
            if (slow == fast) return true;
        }
        return false;
    }
};