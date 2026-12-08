/*
Brute Force

class Solution {
public:
    ListNode* rotateRight(ListNode* head, int k) {
        if (head == nullptr || head->next == nullptr) return head;
        for (int move = 1; move <= k; move++) {
            ListNode* prev = head;
            while (prev->next->next != nullptr) prev = prev->next;
            ListNode* last = prev->next;
            prev->next = nullptr;
            last->next = head;
            head = last;
        }
        return head;
    }
};
*/

/*
Better Approach

class Solution {
public:
    ListNode* rotateRight(ListNode* head, int k) {
        if (head == nullptr || head->next == nullptr) return head;
        int n = 0;
        for (ListNode* curr = head; curr != nullptr; curr = curr->next) n++;
        k = k % n;
        for (int move = 1; move <= k; move++) {
            ListNode* prev = head;
            while (prev->next->next != nullptr) prev = prev->next;
            ListNode* last = prev->next;
            prev->next = nullptr;
            last->next = head;
            head = last;
        }
        return head;
    }
};
*/

class Solution {
public:
    ListNode* rotateRight(ListNode* head, int k) {
        if (head == nullptr || head->next == nullptr) return head;
        int len = 1;
        ListNode* tail = head;
        while (tail->next != nullptr) {
            tail = tail->next;
            len++;
        }
        k = k % len;
        if (k == 0) return head;
        tail->next = head;
        ListNode* newTail = head;
        for (int i = 0; i < len - k - 1; i++) newTail = newTail->next;
        head = newTail->next;
        newTail->next = nullptr;
        return head;
    }
};