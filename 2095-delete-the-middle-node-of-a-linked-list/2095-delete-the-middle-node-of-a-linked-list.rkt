#|
Brute Force

(define/contract (delete-middle head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (cond
    [(not (list-node-next head)) #f]
    [else
     (define nodes
       (list->vector
        (let loop ([curr head])
          (if curr (cons curr (loop (list-node-next curr))) '()))))
     (define mid (quotient (vector-length nodes) 2))
     (set-list-node-next! (vector-ref nodes (sub1 mid)) (list-node-next (vector-ref nodes mid)))
     head]))
|#

#|
Better Approach

(define/contract (delete-middle head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (cond
    [(not (list-node-next head)) #f]
    [else
     (define n (let loop ([curr head] [c 0]) (if curr (loop (list-node-next curr) (add1 c)) c)))
     (define prev
       (for/fold ([curr head]) ([_ (in-range (sub1 (quotient n 2)))])
         (list-node-next curr)))
     (set-list-node-next! prev (list-node-next (list-node-next prev)))
     head]))
|#

(define/contract (delete-middle head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (cond
    [(not (list-node-next head)) #f]
    [else
     (let loop ([slow head] [fast (list-node-next (list-node-next head))])
       (if (and fast (list-node-next fast))
           (loop (list-node-next slow) (list-node-next (list-node-next fast)))
           (set-list-node-next! slow (list-node-next (list-node-next slow)))))
     head]))