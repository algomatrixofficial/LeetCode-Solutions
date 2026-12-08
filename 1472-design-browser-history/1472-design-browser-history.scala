/*
Brute Force

class BrowserHistory(_homepage: String) {
    private val pages = scala.collection.mutable.ArrayBuffer(_homepage)
    private var cur = 0

    def visit(url: String): Unit = {
        while (pages.length - 1 > cur) pages.remove(pages.length - 1)
        pages += url
        cur += 1
    }

    def back(steps: Int): String = {
        cur = math.max(0, cur - steps)
        pages(cur)
    }

    def forward(steps: Int): String = {
        cur = math.min(pages.length - 1, cur + steps)
        pages(cur)
    }
}
*/

/*
Better Approach

class BrowserHistory(_homepage: String) {
    private val backStack = scala.collection.mutable.Stack[String]()
    private val forwardStack = scala.collection.mutable.Stack[String]()
    private var current = _homepage

    def visit(url: String): Unit = {
        backStack.push(current)
        current = url
        forwardStack.clear()
    }

    def back(steps: Int): String = {
        var left = steps
        while (left > 0 && backStack.nonEmpty) {
            forwardStack.push(current)
            current = backStack.pop()
            left -= 1
        }
        current
    }

    def forward(steps: Int): String = {
        var left = steps
        while (left > 0 && forwardStack.nonEmpty) {
            backStack.push(current)
            current = forwardStack.pop()
            left -= 1
        }
        current
    }
}
*/

class BrowserHistory(_homepage: String) {
    private class Page(val url: String) {
        var prev: Page = null
        var next: Page = null
    }

    private var cur = new Page(_homepage)

    def visit(url: String): Unit = {
        val node = new Page(url)
        cur.next = node
        node.prev = cur
        cur = node
    }

    def back(steps: Int): String = {
        var left = steps
        while (left > 0 && cur.prev != null) {
            cur = cur.prev
            left -= 1
        }
        cur.url
    }

    def forward(steps: Int): String = {
        var left = steps
        while (left > 0 && cur.next != null) {
            cur = cur.next
            left -= 1
        }
        cur.url
    }
}