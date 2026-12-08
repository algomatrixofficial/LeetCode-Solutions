"""
Brute Force

class BrowserHistory(object):
    def __init__(self, homepage):
        self.pages = [homepage]
        self.cur = 0

    def visit(self, url):
        while len(self.pages) - 1 > self.cur:
            self.pages.pop()
        self.pages.append(url)
        self.cur += 1

    def back(self, steps):
        self.cur = max(0, self.cur - steps)
        return self.pages[self.cur]

    def forward(self, steps):
        self.cur = min(len(self.pages) - 1, self.cur + steps)
        return self.pages[self.cur]
"""

"""
Better Approach

class BrowserHistory(object):
    def __init__(self, homepage):
        self.back_stack = []
        self.forward_stack = []
        self.current = homepage

    def visit(self, url):
        self.back_stack.append(self.current)
        self.current = url
        self.forward_stack = []

    def back(self, steps):
        while steps > 0 and self.back_stack:
            self.forward_stack.append(self.current)
            self.current = self.back_stack.pop()
            steps -= 1
        return self.current

    def forward(self, steps):
        while steps > 0 and self.forward_stack:
            self.back_stack.append(self.current)
            self.current = self.forward_stack.pop()
            steps -= 1
        return self.current
"""

class Page(object):
    def __init__(self, url):
        self.url = url
        self.prev = None
        self.next = None


class BrowserHistory(object):
    def __init__(self, homepage):
        self.cur = Page(homepage)

    def visit(self, url):
        node = Page(url)
        self.cur.next = node
        node.prev = self.cur
        self.cur = node

    def back(self, steps):
        while steps > 0 and self.cur.prev:
            self.cur = self.cur.prev
            steps -= 1
        return self.cur.url

    def forward(self, steps):
        while steps > 0 and self.cur.next:
            self.cur = self.cur.next
            steps -= 1
        return self.cur.url