/*
Brute Force

type BrowserHistory struct {
    pages []string
    cur   int
}

func Constructor(homepage string) BrowserHistory {
    return BrowserHistory{pages: []string{homepage}}
}

func (this *BrowserHistory) Visit(url string) {
    for len(this.pages)-1 > this.cur {
        this.pages = this.pages[:len(this.pages)-1]
    }
    this.pages = append(this.pages, url)
    this.cur++
}

func (this *BrowserHistory) Back(steps int) string {
    this.cur = max(0, this.cur-steps)
    return this.pages[this.cur]
}

func (this *BrowserHistory) Forward(steps int) string {
    this.cur = min(len(this.pages)-1, this.cur+steps)
    return this.pages[this.cur]
}
*/

/*
Better Approach

type BrowserHistory struct {
    backStack, forwardStack []string
    current                 string
}

func Constructor(homepage string) BrowserHistory {
    return BrowserHistory{current: homepage}
}

func (this *BrowserHistory) Visit(url string) {
    this.backStack = append(this.backStack, this.current)
    this.current = url
    this.forwardStack = nil
}

func (this *BrowserHistory) Back(steps int) string {
    for steps > 0 && len(this.backStack) > 0 {
        this.forwardStack = append(this.forwardStack, this.current)
        this.current = this.backStack[len(this.backStack)-1]
        this.backStack = this.backStack[:len(this.backStack)-1]
        steps--
    }
    return this.current
}

func (this *BrowserHistory) Forward(steps int) string {
    for steps > 0 && len(this.forwardStack) > 0 {
        this.backStack = append(this.backStack, this.current)
        this.current = this.forwardStack[len(this.forwardStack)-1]
        this.forwardStack = this.forwardStack[:len(this.forwardStack)-1]
        steps--
    }
    return this.current
}
*/

type Page struct {
    url        string
    prev, next *Page
}

type BrowserHistory struct {
    cur *Page
}

func Constructor(homepage string) BrowserHistory {
    return BrowserHistory{cur: &Page{url: homepage}}
}

func (this *BrowserHistory) Visit(url string) {
    node := &Page{url: url, prev: this.cur}
    this.cur.next = node
    this.cur = node
}

func (this *BrowserHistory) Back(steps int) string {
    for steps > 0 && this.cur.prev != nil {
        this.cur = this.cur.prev
        steps--
    }
    return this.cur.url
}

func (this *BrowserHistory) Forward(steps int) string {
    for steps > 0 && this.cur.next != nil {
        this.cur = this.cur.next
        steps--
    }
    return this.cur.url
}