/*
Brute Force

class MyStack {
    private $q1;
    private $q2;

    function __construct() {
        $this->q1 = new SplQueue();
        $this->q2 = new SplQueue();
    }

    function push($x) {
        $this->q1->enqueue($x);
    }

    function pop() {
        while ($this->q1->count() > 1) {
            $this->q2->enqueue($this->q1->dequeue());
        }
        $last = $this->q1->dequeue();
        [$this->q1, $this->q2] = [$this->q2, $this->q1];
        return $last;
    }

    function top() {
        while ($this->q1->count() > 1) {
            $this->q2->enqueue($this->q1->dequeue());
        }
        $last = $this->q1->dequeue();
        $this->q2->enqueue($last);
        [$this->q1, $this->q2] = [$this->q2, $this->q1];
        return $last;
    }

    function empty() {
        return $this->q1->isEmpty();
    }
}
*/

/*
Better Approach

class MyStack {
    private $q1;
    private $q2;

    function __construct() {
        $this->q1 = new SplQueue();
        $this->q2 = new SplQueue();
    }

    function push($x) {
        $this->q2->enqueue($x);
        while (!$this->q1->isEmpty()) {
            $this->q2->enqueue($this->q1->dequeue());
        }
        [$this->q1, $this->q2] = [$this->q2, $this->q1];
    }

    function pop() {
        return $this->q1->dequeue();
    }

    function top() {
        return $this->q1->bottom();
    }

    function empty() {
        return $this->q1->isEmpty();
    }
}
*/

class MyStack {
    private $q;

    function __construct() {
        $this->q = new SplQueue();
    }

    function push($x) {
        $this->q->enqueue($x);
        $n = $this->q->count();
        for ($i = 0; $i < $n - 1; $i++) {
            $this->q->enqueue($this->q->dequeue());
        }
    }

    function pop() {
        return $this->q->dequeue();
    }

    function top() {
        return $this->q->bottom();
    }

    function empty() {
        return $this->q->isEmpty();
    }
}
