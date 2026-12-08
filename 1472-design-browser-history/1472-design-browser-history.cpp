/*
Brute Force

class BrowserHistory {
    vector<string> pages;
    int cur;

public:
    BrowserHistory(string homepage) : pages{homepage}, cur(0) {}

    void visit(string url) {
        while ((int)pages.size() - 1 > cur) pages.pop_back();
        pages.push_back(url);
        cur++;
    }

    string back(int steps) {
        cur = max(0, cur - steps);
        return pages[cur];
    }

    string forward(int steps) {
        cur = min((int)pages.size() - 1, cur + steps);
        return pages[cur];
    }
};
*/

/*
Better Approach

class BrowserHistory {
    stack<string> backStack, forwardStack;
    string current;

public:
    BrowserHistory(string homepage) : current(homepage) {}

    void visit(string url) {
        backStack.push(current);
        current = url;
        forwardStack = stack<string>();
    }

    string back(int steps) {
        while (steps > 0 && !backStack.empty()) {
            forwardStack.push(current);
            current = backStack.top();
            backStack.pop();
            steps--;
        }
        return current;
    }

    string forward(int steps) {
        while (steps > 0 && !forwardStack.empty()) {
            backStack.push(current);
            current = forwardStack.top();
            forwardStack.pop();
            steps--;
        }
        return current;
    }
};
*/

class BrowserHistory {
    struct Node {
        string url;
        Node* prev;
        Node* next;
        Node(string u) : url(u), prev(nullptr), next(nullptr) {}
    };
    Node* cur;

public:
    BrowserHistory(string homepage) : cur(new Node(homepage)) {}

    void visit(string url) {
        Node* node = new Node(url);
        cur->next = node;
        node->prev = cur;
        cur = node;
    }

    string back(int steps) {
        while (steps > 0 && cur->prev != nullptr) {
            cur = cur->prev;
            steps--;
        }
        return cur->url;
    }

    string forward(int steps) {
        while (steps > 0 && cur->next != nullptr) {
            cur = cur->next;
            steps--;
        }
        return cur->url;
    }
};