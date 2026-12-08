/*
Brute Force

class BrowserHistory {
    private final List<String> pages = new ArrayList<>();
    private int cur = 0;

    public BrowserHistory(String homepage) {
        pages.add(homepage);
    }

    public void visit(String url) {
        while (pages.size() - 1 > cur) pages.remove(pages.size() - 1);
        pages.add(url);
        cur++;
    }

    public String back(int steps) {
        cur = Math.max(0, cur - steps);
        return pages.get(cur);
    }

    public String forward(int steps) {
        cur = Math.min(pages.size() - 1, cur + steps);
        return pages.get(cur);
    }
}
*/

/*
Better Approach

class BrowserHistory {
    private final Deque<String> backStack = new ArrayDeque<>();
    private Deque<String> forwardStack = new ArrayDeque<>();
    private String current;

    public BrowserHistory(String homepage) {
        current = homepage;
    }

    public void visit(String url) {
        backStack.push(current);
        current = url;
        forwardStack = new ArrayDeque<>();
    }

    public String back(int steps) {
        while (steps > 0 && !backStack.isEmpty()) {
            forwardStack.push(current);
            current = backStack.pop();
            steps--;
        }
        return current;
    }

    public String forward(int steps) {
        while (steps > 0 && !forwardStack.isEmpty()) {
            backStack.push(current);
            current = forwardStack.pop();
            steps--;
        }
        return current;
    }
}
*/

class BrowserHistory {
    private static class Node {
        String url;
        Node prev, next;
        Node(String url) { this.url = url; }
    }

    private Node cur;

    public BrowserHistory(String homepage) {
        cur = new Node(homepage);
    }

    public void visit(String url) {
        Node node = new Node(url);
        cur.next = node;
        node.prev = cur;
        cur = node;
    }

    public String back(int steps) {
        while (steps > 0 && cur.prev != null) {
            cur = cur.prev;
            steps--;
        }
        return cur.url;
    }

    public String forward(int steps) {
        while (steps > 0 && cur.next != null) {
            cur = cur.next;
            steps--;
        }
        return cur.url;
    }
}