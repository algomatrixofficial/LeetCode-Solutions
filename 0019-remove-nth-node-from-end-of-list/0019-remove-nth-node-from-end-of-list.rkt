#|
Brute Force

(define/contract (remove-nth-from-end head n)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define count
    (let loop ([curr head] [c 0])
      (if curr (loop (list-node-next curr) (add1 c)) c)))
  (cond
    [(= count n) (list-node-next head)]
    [else
     (define curr head)
     (for ([_ (in-range (- count n 1))])
       (set! curr (list-node-next curr)))
     (set-list-node-next! curr (list-node-next (list-node-next curr)))
     head]))
|#

#|
Better Approach

(define/contract (remove-nth-from-end head n)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define nodes
    (list->vector
     (let loop ([curr head])
       (if curr (cons curr (loop (list-node-next curr))) '()))))
  (define index (- (vector-length nodes) n))
  (cond
    [(= index 0) (list-node-next head)]
    [else
     (set-list-node-next! (vector-ref nodes (- index 1))
                          (list-node-next (vector-ref nodes index)))
     head]))
|#

(define/contract (remove-nth-from-end head n)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define dummy (list-node 0 head))
  (define slow dummy)
  (define fast dummy)
  (for ([_ (in-range n)])
    (set! fast (list-node-next fast)))
  (let loop ()
    (when (list-node-next fast)
      (set! slow (list-node-next slow))
      (set! fast (list-node-next fast))
      (loop)))
  (set-list-node-next! slow (list-node-next (list-node-next slow)))
  (list-node-next dummy))