#|
Brute Force

(define/contract (merge-k-lists lists)
  (-> (listof (or/c list-node? #f)) (or/c list-node? #f))
  (define (to-values node)
    (if node (cons (list-node-val node) (to-values (list-node-next node))) '()))
  (foldr (lambda (val acc) (list-node val acc))
         #f
         (sort (append-map to-values lists) <)))
|#

#|
Better Approach

(define (merge-two first second)
  (cond
    [(not first) second]
    [(not second) first]
    [(<= (list-node-val first) (list-node-val second))
     (set-list-node-next! first (merge-two (list-node-next first) second))
     first]
    [else
     (set-list-node-next! second (merge-two first (list-node-next second)))
     second]))

(define/contract (merge-k-lists lists)
  (-> (listof (or/c list-node? #f)) (or/c list-node? #f))
  (foldl (lambda (head result) (merge-two result head)) #f lists))
|#

(require data/heap)

(define/contract (merge-k-lists lists)
  (-> (listof (or/c list-node? #f)) (or/c list-node? #f))
  (define heap (make-heap (lambda (a b) (<= (list-node-val a) (list-node-val b)))))
  (for ([head lists] #:when head)
    (heap-add! heap head))
  (define dummy (list-node 0 #f))
  (define tail dummy)
  (let loop ()
    (when (> (heap-count heap) 0)
      (define smallest (heap-min heap))
      (heap-remove-min! heap)
      (set-list-node-next! tail smallest)
      (set! tail smallest)
      (when (list-node-next smallest)
        (heap-add! heap (list-node-next smallest)))
      (loop)))
  (list-node-next dummy))