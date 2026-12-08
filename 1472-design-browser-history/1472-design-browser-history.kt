/*
Brute Force

class BrowserHistory(homepage: String) {
    private val pages = arrayListOf(homepage)
    private var cur = 0

    fun visit(url: String) {
        while (pages.size - 1 > cur) pages.removeAt(pages.size - 1)
        pages.add(url)
        cur++
    }

    fun back(steps: Int): String {
        cur = maxOf(0, cur - steps)
        return pages[cur]
    }

    fun forward(steps: Int): String {
        cur = minOf(pages.size - 1, cur + steps)
        return pages[cur]
    }
}
*/

/*
Better Approach

class BrowserHistory(homepage: String) {
    private val backStack = ArrayDeque<String>()
    private val forwardStack = ArrayDeque<String>()
    private var current = homepage

    fun visit(url: String) {
        backStack.addLast(current)
        current = url
        forwardStack.clear()
    }

    fun back(steps: Int): String {
        var left = steps
        while (left > 0 && backStack.isNotEmpty()) {
            forwardStack.addLast(current)
            current = backStack.removeLast()
            left--
        }
        return current
    }

    fun forward(steps: Int): String {
        var left = steps
        while (left > 0 && forwardStack.isNotEmpty()) {
            backStack.addLast(current)
            current = forwardStack.removeLast()
            left--
        }
        return current
    }
}
*/

class BrowserHistory(homepage: String) {
    private class Page(val url: String) {
        var prev: Page? = null
        var next: Page? = null
    }

    private var cur = Page(homepage)

    fun visit(url: String) {
        val node = Page(url)
        cur.next = node
        node.prev = cur
        cur = node
    }

    fun back(steps: Int): String {
        var left = steps
        while (left > 0 && cur.prev != null) {
            cur = cur.prev!!
            left--
        }
        return cur.url
    }

    fun forward(steps: Int): String {
        var left = steps
        while (left > 0 && cur.next != null) {
            cur = cur.next!!
            left--
        }
        return cur.url
    }
}