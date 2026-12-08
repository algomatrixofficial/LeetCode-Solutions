/*
Brute Force

class BrowserHistory {
    private var pages: [String]
    private var cur = 0

    init(_ homepage: String) {
        pages = [homepage]
    }

    func visit(_ url: String) {
        while pages.count - 1 > cur { pages.removeLast() }
        pages.append(url)
        cur += 1
    }

    func back(_ steps: Int) -> String {
        cur = max(0, cur - steps)
        return pages[cur]
    }

    func forward(_ steps: Int) -> String {
        cur = min(pages.count - 1, cur + steps)
        return pages[cur]
    }
}
*/

/*
Better Approach

class BrowserHistory {
    private var backStack: [String] = []
    private var forwardStack: [String] = []
    private var current: String

    init(_ homepage: String) {
        current = homepage
    }

    func visit(_ url: String) {
        backStack.append(current)
        current = url
        forwardStack.removeAll()
    }

    func back(_ steps: Int) -> String {
        var left = steps
        while left > 0, let page = backStack.popLast() {
            forwardStack.append(current)
            current = page
            left -= 1
        }
        return current
    }

    func forward(_ steps: Int) -> String {
        var left = steps
        while left > 0, let page = forwardStack.popLast() {
            backStack.append(current)
            current = page
            left -= 1
        }
        return current
    }
}
*/

class BrowserHistory {
    private class Page {
        let url: String
        var prev: Page?
        var next: Page?
        init(_ url: String) { self.url = url }
    }

    private var cur: Page

    init(_ homepage: String) {
        cur = Page(homepage)
    }

    func visit(_ url: String) {
        let node = Page(url)
        cur.next = node
        node.prev = cur
        cur = node
    }

    func back(_ steps: Int) -> String {
        var left = steps
        while left > 0, let prev = cur.prev {
            cur = prev
            left -= 1
        }
        return cur.url
    }

    func forward(_ steps: Int) -> String {
        var left = steps
        while left > 0, let next = cur.next {
            cur = next
            left -= 1
        }
        return cur.url
    }
}