#|
Brute Force

(define/contract (sort-list head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (define dummy (list-node 0 #f))
  (let loop ([curr head])
    (when curr
      (define next (list-node-next curr))
      (define prev dummy)
      (let walk ()
        (when (and (list-node-next prev)
                   (< (list-node-val (list-node-next prev)) (list-node-val curr)))
          (set! prev (list-node-next prev))
          (walk)))
      (set-list-node-next! curr (list-node-next prev))
      (set-list-node-next! prev curr)
      (loop next)))
  (list-node-next dummy))
|#

#|
Better Approach

(define/contract (sort-list head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (define values
    (sort (let loop ([curr head])
            (if curr (cons (list-node-val curr) (loop (list-node-next curr))) '()))
          <))
  (let loop ([curr head] [vals values])
    (when curr
      (set-list-node-val! curr (car vals))
      (loop (list-node-next curr) (cdr vals))))
  head)
|#

(define (find-middle head)
  (let loop ([slow head] [fast (list-node-next head)])
    (if (and fast (list-node-next fast))
        (loop (list-node-next slow) (list-node-next (list-node-next fast)))
        slow)))

(define (merge left right)
  (define dummy (list-node 0 #f))
  (let loop ([tail dummy] [left left] [right right])
    (cond
      [(and left right)
       (if (<= (list-node-val left) (list-node-val right))
           (begin (set-list-node-next! tail left) (loop left (list-node-next left) right))
           (begin (set-list-node-next! tail right) (loop right left (list-node-next right))))]
      [else (set-list-node-next! tail (or left right))]))
  (list-node-next dummy))

(define/contract (sort-list head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (cond
    [(or (not head) (not (list-node-next head))) head]
    [else
     (define middle (find-middle head))
     (define right (list-node-next middle))
     (set-list-node-next! middle #f)
     (merge (sort-list head) (sort-list right))]))