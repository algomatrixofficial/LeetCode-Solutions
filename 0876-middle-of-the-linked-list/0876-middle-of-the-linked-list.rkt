#|
Brute Force

(define/contract (middle-node head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (define nodes
    (list->vector
     (let loop ([curr head])
       (if curr (cons curr (loop (list-node-next curr))) '()))))
  (vector-ref nodes (quotient (vector-length nodes) 2)))
|#

#|
Better Approach

(define/contract (middle-node head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (define n (let loop ([curr head] [c 0]) (if curr (loop (list-node-next curr) (add1 c)) c)))
  (for/fold ([curr head]) ([_ (in-range (quotient n 2))])
    (list-node-next curr)))
|#

(define/contract (middle-node head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (let loop ([slow head] [fast head])
    (if (and fast (list-node-next fast))
        (loop (list-node-next slow) (list-node-next (list-node-next fast)))
        slow)))