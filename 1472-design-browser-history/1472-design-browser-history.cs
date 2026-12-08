/*
Brute Force

public class BrowserHistory {
    private readonly List<string> pages = new List<string>();
    private int cur = 0;

    public BrowserHistory(string homepage) {
        pages.Add(homepage);
    }

    public void Visit(string url) {
        while (pages.Count - 1 > cur) pages.RemoveAt(pages.Count - 1);
        pages.Add(url);
        cur++;
    }

    public string Back(int steps) {
        cur = Math.Max(0, cur - steps);
        return pages[cur];
    }

    public string Forward(int steps) {
        cur = Math.Min(pages.Count - 1, cur + steps);
        return pages[cur];
    }
}
*/

/*
Better Approach

public class BrowserHistory {
    private readonly Stack<string> backStack = new Stack<string>();
    private Stack<string> forwardStack = new Stack<string>();
    private string current;

    public BrowserHistory(string homepage) {
        current = homepage;
    }

    public void Visit(string url) {
        backStack.Push(current);
        current = url;
        forwardStack = new Stack<string>();
    }

    public string Back(int steps) {
        while (steps > 0 && backStack.Count > 0) {
            forwardStack.Push(current);
            current = backStack.Pop();
            steps--;
        }
        return current;
    }

    public string Forward(int steps) {
        while (steps > 0 && forwardStack.Count > 0) {
            backStack.Push(current);
            current = forwardStack.Pop();
            steps--;
        }
        return current;
    }
}
*/

public class BrowserHistory {
    private class Node {
        public string url;
        public Node prev, next;
        public Node(string url) { this.url = url; }
    }

    private Node cur;

    public BrowserHistory(string homepage) {
        cur = new Node(homepage);
    }

    public void Visit(string url) {
        Node node = new Node(url);
        cur.next = node;
        node.prev = cur;
        cur = node;
    }

    public string Back(int steps) {
        while (steps > 0 && cur.prev != null) {
            cur = cur.prev;
            steps--;
        }
        return cur.url;
    }

    public string Forward(int steps) {
        while (steps > 0 && cur.next != null) {
            cur = cur.next;
            steps--;
        }
        return cur.url;
    }
}