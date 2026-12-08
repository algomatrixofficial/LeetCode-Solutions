/*
Brute Force

class Solution {
public:
    ListNode *detectCycle(ListNode *head) {
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) {
            ListNode* check = head;
            while (true) {
                if (curr->next == check) return check;
                if (check == curr) break;
                check = check->next;
            }
        }
        return nullptr;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode *detectCycle(ListNode *head) {
        unordered_set<ListNode*> visited;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) {
            if (visited.count(curr)) return curr;
            visited.insert(curr);
        }
        return nullptr;
    }
};
*/

class Solution {
public:
    ListNode *detectCycle(ListNode *head) {
        ListNode* slow = head;
        ListNode* fast = head;
        while (fast != nullptr && fast->next != nullptr) {
            slow = slow->next;
            fast = fast->next->next;
            if (slow == fast) {
                slow = head;
                while (slow != fast) {
                    slow = slow->next;
                    fast = fast->next;
                }
                return slow;
            }
        }
        return nullptr;
    }
};