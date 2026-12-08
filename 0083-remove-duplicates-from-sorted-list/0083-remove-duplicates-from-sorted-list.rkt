#|
Brute Force

(define/contract (delete-duplicates head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (define (to-values node)
    (if node (cons (list-node-val node) (to-values (list-node-next node))) '()))
  (define vals
    (reverse
     (for/fold ([acc '()]) ([v (to-values head)])
       (if (and (pair? acc) (= (car acc) v)) acc (cons v acc)))))
  (foldr (lambda (val acc) (list-node val acc)) #f vals))
|#

#|
Better Approach

(define/contract (delete-duplicates head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (cond
    [(or (not head) (not (list-node-next head))) head]
    [else
     (set-list-node-next! head (delete-duplicates (list-node-next head)))
     (when (= (list-node-val head) (list-node-val (list-node-next head)))
       (set-list-node-next! head (list-node-next (list-node-next head))))
     head]))
|#

(define/contract (delete-duplicates head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (let loop ([curr head])
    (when (and curr (list-node-next curr))
      (cond
        [(= (list-node-val curr) (list-node-val (list-node-next curr)))
         (set-list-node-next! curr (list-node-next (list-node-next curr)))
         (loop curr)]
        [else (loop (list-node-next curr))])))
  head)