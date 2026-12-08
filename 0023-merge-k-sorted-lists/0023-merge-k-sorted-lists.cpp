/*
Brute Force

class Solution {
public:
    ListNode* mergeKLists(vector<ListNode*>& lists) {
        vector<int> values;
        for (ListNode* head : lists)
            for (ListNode* curr = head; curr != nullptr; curr = curr->next) values.push_back(curr->val);
        sort(values.begin(), values.end());
        ListNode dummy(0);
        ListNode* tail = &dummy;
        for (int val : values) {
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
    ListNode* mergeKLists(vector<ListNode*>& lists) {
        ListNode* result = nullptr;
        for (ListNode* head : lists) result = mergeTwo(result, head);
        return result;
    }

    ListNode* mergeTwo(ListNode* first, ListNode* second) {
        ListNode dummy(0);
        ListNode* tail = &dummy;
        while (first != nullptr && second != nullptr) {
            if (first->val <= second->val) {
                tail->next = first;
                first = first->next;
            } else {
                tail->next = second;
                second = second->next;
            }
            tail = tail->next;
        }
        tail->next = first != nullptr ? first : second;
        return dummy.next;
    }
};
*/

class Solution {
public:
    ListNode* mergeKLists(vector<ListNode*>& lists) {
        auto cmp = [](ListNode* a, ListNode* b) { return a->val > b->val; };
        priority_queue<ListNode*, vector<ListNode*>, decltype(cmp)> heap(cmp);
        for (ListNode* head : lists)
            if (head != nullptr) heap.push(head);
        ListNode dummy(0);
        ListNode* tail = &dummy;
        while (!heap.empty()) {
            ListNode* smallest = heap.top();
            heap.pop();
            tail->next = smallest;
            tail = tail->next;
            if (smallest->next != nullptr) heap.push(smallest->next);
        }
        return dummy.next;
    }
};