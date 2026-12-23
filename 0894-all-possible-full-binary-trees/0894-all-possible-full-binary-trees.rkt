#|
Brute Force

(define/contract (all-possible-fbt n)
  (-> exact-integer? (listof (or/c tree-node? #f)))
  (cond
    [(even? n) '()]
    [(= n 1) (list (tree-node 0 #f #f))]
    [else
     (for*/list ([left (in-range 1 (- n 1) 2)]
                 [l (all-possible-fbt left)]
                 [r (all-possible-fbt (- n 1 left))])
       (tree-node 0 l r))]))
|#

#|
Better Approach

(define/contract (all-possible-fbt n)
  (-> exact-integer? (listof (or/c tree-node? #f)))
  (define memo (make-hash))
  (define (build k)
    (cond
      [(even? k) '()]
      [(= k 1) (list (tree-node 0 #f #f))]
      [else
       (hash-ref! memo k
                  (lambda ()
                    (for*/list ([left (in-range 1 (- k 1) 2)]
                                [l (build left)]
                                [r (build (- k 1 left))])
                      (tree-node 0 l r))))]))
  (build n))
|#

(define/contract (all-possible-fbt n)
  (-> exact-integer? (listof (or/c tree-node? #f)))
  (cond
    [(even? n) '()]
    [else
     (define dp (make-vector (+ n 1) '()))
     (vector-set! dp 1 (list (tree-node 0 #f #f)))
     (for ([size (in-range 3 (+ n 1) 2)])
       (vector-set! dp size
                    (for*/list ([left (in-range 1 (- size 1) 2)]
                                [l (vector-ref dp left)]
                                [r (vector-ref dp (- size 1 left))])
                      (tree-node 0 l r))))
     (vector-ref dp n)]))
