/*
Brute Force

struct BrowserHistory {
    pages: Vec<String>,
    cur: usize,
}

impl BrowserHistory {
    fn new(homepage: String) -> Self {
        BrowserHistory { pages: vec![homepage], cur: 0 }
    }

    fn visit(&mut self, url: String) {
        self.pages.truncate(self.cur + 1);
        self.pages.push(url);
        self.cur += 1;
    }

    fn back(&mut self, steps: i32) -> String {
        self.cur = self.cur.saturating_sub(steps as usize);
        self.pages[self.cur].clone()
    }

    fn forward(&mut self, steps: i32) -> String {
        self.cur = (self.cur + steps as usize).min(self.pages.len() - 1);
        self.pages[self.cur].clone()
    }
}
*/

/*
Better Approach

struct BrowserHistory {
    back_stack: Vec<String>,
    forward_stack: Vec<String>,
    current: String,
}

impl BrowserHistory {
    fn new(homepage: String) -> Self {
        BrowserHistory { back_stack: Vec::new(), forward_stack: Vec::new(), current: homepage }
    }

    fn visit(&mut self, url: String) {
        let previous = std::mem::replace(&mut self.current, url);
        self.back_stack.push(previous);
        self.forward_stack.clear();
    }

    fn back(&mut self, steps: i32) -> String {
        let mut steps = steps;
        while steps > 0 {
            match self.back_stack.pop() {
                Some(page) => {
                    let previous = std::mem::replace(&mut self.current, page);
                    self.forward_stack.push(previous);
                    steps -= 1;
                }
                None => break,
            }
        }
        self.current.clone()
    }

    fn forward(&mut self, steps: i32) -> String {
        let mut steps = steps;
        while steps > 0 {
            match self.forward_stack.pop() {
                Some(page) => {
                    let previous = std::mem::replace(&mut self.current, page);
                    self.back_stack.push(previous);
                    steps -= 1;
                }
                None => break,
            }
        }
        self.current.clone()
    }
}
*/

struct Page {
    url: String,
    prev: Option<usize>,
    next: Option<usize>,
}

struct BrowserHistory {
    pages: Vec<Page>,
    cur: usize,
}

impl BrowserHistory {
    fn new(homepage: String) -> Self {
        BrowserHistory { pages: vec![Page { url: homepage, prev: None, next: None }], cur: 0 }
    }

    fn visit(&mut self, url: String) {
        let node = self.pages.len();
        self.pages.push(Page { url, prev: Some(self.cur), next: None });
        self.pages[self.cur].next = Some(node);
        self.cur = node;
    }

    fn back(&mut self, steps: i32) -> String {
        let mut steps = steps;
        while steps > 0 {
            match self.pages[self.cur].prev {
                Some(prev) => self.cur = prev,
                None => break,
            }
            steps -= 1;
        }
        self.pages[self.cur].url.clone()
    }

    fn forward(&mut self, steps: i32) -> String {
        let mut steps = steps;
        while steps > 0 {
            match self.pages[self.cur].next {
                Some(next) => self.cur = next,
                None => break,
            }
            steps -= 1;
        }
        self.pages[self.cur].url.clone()
    }
}