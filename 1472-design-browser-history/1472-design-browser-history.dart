/*
Brute Force

class BrowserHistory {
  final List<String> pages;
  int cur = 0;

  BrowserHistory(String homepage) : pages = [homepage];

  void visit(String url) {
    while (pages.length - 1 > cur) pages.removeLast();
    pages.add(url);
    cur++;
  }

  String back(int steps) {
    cur = cur - steps > 0 ? cur - steps : 0;
    return pages[cur];
  }

  String forward(int steps) {
    cur = cur + steps < pages.length - 1 ? cur + steps : pages.length - 1;
    return pages[cur];
  }
}
*/

/*
Better Approach

class BrowserHistory {
  final List<String> backStack = [];
  List<String> forwardStack = [];
  String current;

  BrowserHistory(String homepage) : current = homepage;

  void visit(String url) {
    backStack.add(current);
    current = url;
    forwardStack = [];
  }

  String back(int steps) {
    while (steps > 0 && backStack.isNotEmpty) {
      forwardStack.add(current);
      current = backStack.removeLast();
      steps--;
    }
    return current;
  }

  String forward(int steps) {
    while (steps > 0 && forwardStack.isNotEmpty) {
      backStack.add(current);
      current = forwardStack.removeLast();
      steps--;
    }
    return current;
  }
}
*/

class Page {
  final String url;
  Page? prev;
  Page? next;
  Page(this.url);
}

class BrowserHistory {
  Page cur;

  BrowserHistory(String homepage) : cur = Page(homepage);

  void visit(String url) {
    Page node = Page(url);
    cur.next = node;
    node.prev = cur;
    cur = node;
  }

  String back(int steps) {
    while (steps > 0 && cur.prev != null) {
      cur = cur.prev!;
      steps--;
    }
    return cur.url;
  }

  String forward(int steps) {
    while (steps > 0 && cur.next != null) {
      cur = cur.next!;
      steps--;
    }
    return cur.url;
  }
}