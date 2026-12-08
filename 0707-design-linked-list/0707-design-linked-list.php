/*
Brute Force

class MyLinkedList {
    private $arr = [];

    function __construct() {}

    function get($index) {
        return $index < count($this->arr) ? $this->arr[$index] : -1;
    }

    function addAtHead($val) {
        $this->addAtIndex(0, $val);
    }

    function addAtTail($val) {
        $this->addAtIndex(count($this->arr), $val);
    }

    function addAtIndex($index, $val) {
        if ($index <= count($this->arr)) array_splice($this->arr, $index, 0, [$val]);
    }

    function deleteAtIndex($index) {
        if ($index < count($this->arr)) array_splice($this->arr, $index, 1);
    }
}
*/

/*
Better Approach

class SinglyNode {
    public $val;
    public $next = null;
    function __construct($val = 0, $next = null) {
        $this->val = $val;
        $this->next = $next;
    }
}

class MyLinkedList {
    private $dummy;
    private $size = 0;

    function __construct() {
        $this->dummy = new SinglyNode();
    }

    function get($index) {
        if ($index >= $this->size) return -1;
        $curr = $this->dummy->next;
        for ($i = 0; $i < $index; $i++) $curr = $curr->next;
        return $curr->val;
    }

    function addAtHead($val) {
        $this->addAtIndex(0, $val);
    }

    function addAtTail($val) {
        $this->addAtIndex($this->size, $val);
    }

    function addAtIndex($index, $val) {
        if ($index > $this->size) return;
        $prev = $this->dummy;
        for ($i = 0; $i < $index; $i++) $prev = $prev->next;
        $prev->next = new SinglyNode($val, $prev->next);
        $this->size++;
    }

    function deleteAtIndex($index) {
        if ($index >= $this->size) return;
        $prev = $this->dummy;
        for ($i = 0; $i < $index; $i++) $prev = $prev->next;
        $prev->next = $prev->next->next;
        $this->size--;
    }
}
*/

class DoublyNode {
    public $val;
    public $prev = null;
    public $next = null;
    function __construct($val = 0) {
        $this->val = $val;
    }
}

class MyLinkedList {
    private $head;
    private $tail;
    private $size = 0;

    function __construct() {
        $this->head = new DoublyNode();
        $this->tail = new DoublyNode();
        $this->head->next = $this->tail;
        $this->tail->prev = $this->head;
    }

    private function nodeAt($index) {
        if ($index < $this->size - $index) {
            $curr = $this->head->next;
            for ($i = 0; $i < $index; $i++) $curr = $curr->next;
        } else {
            $curr = $this->tail->prev;
            for ($i = 0; $i < $this->size - 1 - $index; $i++) $curr = $curr->prev;
        }
        return $curr;
    }

    function get($index) {
        if ($index >= $this->size) return -1;
        return $this->nodeAt($index)->val;
    }

    function addAtHead($val) {
        $this->addAtIndex(0, $val);
    }

    function addAtTail($val) {
        $this->addAtIndex($this->size, $val);
    }

    function addAtIndex($index, $val) {
        if ($index > $this->size) return;
        $after = $index == $this->size ? $this->tail : $this->nodeAt($index);
        $before = $after->prev;
        $node = new DoublyNode($val);
        $node->prev = $before;
        $node->next = $after;
        $before->next = $node;
        $after->prev = $node;
        $this->size++;
    }

    function deleteAtIndex($index) {
        if ($index >= $this->size) return;
        $node = $this->nodeAt($index);
        $node->prev->next = $node->next;
        $node->next->prev = $node->prev;
        $this->size--;
    }
}