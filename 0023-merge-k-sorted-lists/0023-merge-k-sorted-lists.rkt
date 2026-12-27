#|
Brute Force

(define/contract (merge-k-lists lists)
  (-> (listof (or/c list-node? #f)) (or/c list-node? #f))
  (define values
    (sort (append* (for/list ([head lists])
                     (let loop ([curr head]) (if curr (cons (list-node-val curr) (loop (list-node-next curr))) '()))))
          <))
  (foldr (lambda (val next) (list-node val next)) #f values))
|#

#|
Better Approach

(define/contract (merge-k-lists lists)
  (-> (listof (or/c list-node? #f)) (or/c list-node? #f))
  (define (merge-two first second)
    (define dummy (make-list-node 0))
    (let loop ([first first] [second second] [tail dummy])
      (cond
        [(and first second (<= (list-node-val first) (list-node-val second)))
         (set-list-node-next! tail first)
         (loop (list-node-next first) second first)]
        [(and first second)
         (set-list-node-next! tail second)
         (loop first (list-node-next second) second)]
        [else (set-list-node-next! tail (or first second))]))
    (list-node-next dummy))
  (for/fold ([result #f]) ([head lists]) (merge-two result head)))
|#

(define/contract (merge-k-lists lists)
  (-> (listof (or/c list-node? #f)) (or/c list-node? #f))
  (define (heap-merge a b)
    (cond
      [(not a) b]
      [(not b) a]
      [(<= (list-node-val (vector-ref a 0)) (list-node-val (vector-ref b 0)))
       (vector (vector-ref a 0) (heap-merge (vector-ref a 2) b) (vector-ref a 1))]
      [else (heap-merge b a)]))
  (define (heap-push heap node) (heap-merge heap (vector node #f #f)))
  (define dummy (make-list-node 0))
  (let loop ([heap (for/fold ([heap #f]) ([head lists] #:when head) (heap-push heap head))] [tail dummy])
    (when heap
      (define smallest (vector-ref heap 0))
      (define rest (heap-merge (vector-ref heap 1) (vector-ref heap 2)))
      (set-list-node-next! tail smallest)
      (loop (if (list-node-next smallest) (heap-push rest (list-node-next smallest)) rest) smallest)))
  (list-node-next dummy))
