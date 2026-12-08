/*
Brute Force

class BrowserHistory {
    private $pages;
    private $cur = 0;

    function __construct($homepage) {
        $this->pages = [$homepage];
    }

    function visit($url) {
        while (count($this->pages) - 1 > $this->cur) array_pop($this->pages);
        $this->pages[] = $url;
        $this->cur++;
    }

    function back($steps) {
        $this->cur = max(0, $this->cur - $steps);
        return $this->pages[$this->cur];
    }

    function forward($steps) {
        $this->cur = min(count($this->pages) - 1, $this->cur + $steps);
        return $this->pages[$this->cur];
    }
}
*/

/*
Better Approach

class BrowserHistory {
    private $backStack = [];
    private $forwardStack = [];
    private $current;

    function __construct($homepage) {
        $this->current = $homepage;
    }

    function visit($url) {
        $this->backStack[] = $this->current;
        $this->current = $url;
        $this->forwardStack = [];
    }

    function back($steps) {
        while ($steps > 0 && count($this->backStack) > 0) {
            $this->forwardStack[] = $this->current;
            $this->current = array_pop($this->backStack);
            $steps--;
        }
        return $this->current;
    }

    function forward($steps) {
        while ($steps > 0 && count($this->forwardStack) > 0) {
            $this->backStack[] = $this->current;
            $this->current = array_pop($this->forwardStack);
            $steps--;
        }
        return $this->current;
    }
}
*/

class Page {
    public $url;
    public $prev = null;
    public $next = null;
    function __construct($url) {
        $this->url = $url;
    }
}

class BrowserHistory {
    private $cur;

    function __construct($homepage) {
        $this->cur = new Page($homepage);
    }

    function visit($url) {
        $node = new Page($url);
        $this->cur->next = $node;
        $node->prev = $this->cur;
        $this->cur = $node;
    }

    function back($steps) {
        while ($steps > 0 && $this->cur->prev !== null) {
            $this->cur = $this->cur->prev;
            $steps--;
        }
        return $this->cur->url;
    }

    function forward($steps) {
        while ($steps > 0 && $this->cur->next !== null) {
            $this->cur = $this->cur->next;
            $steps--;
        }
        return $this->cur->url;
    }
}