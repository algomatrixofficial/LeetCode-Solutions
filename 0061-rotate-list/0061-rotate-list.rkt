#|
Brute Force

(define/contract (rotate-right head k)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (cond
    [(or (not head) (not (list-node-next head))) head]
    [else
     (for ([_ (in-range k)])
       (define prev head)
       (let loop ()
         (when (list-node-next (list-node-next prev))
           (set! prev (list-node-next prev))
           (loop)))
       (define last (list-node-next prev))
       (set-list-node-next! prev #f)
       (set-list-node-next! last head)
       (set! head last))
     head]))
|#

#|
Better Approach

(define/contract (rotate-right head k)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (cond
    [(or (not head) (not (list-node-next head))) head]
    [else
     (define n (let loop ([curr head] [c 0]) (if curr (loop (list-node-next curr) (add1 c)) c)))
     (for ([_ (in-range (modulo k n))])
       (define prev head)
       (let loop ()
         (when (list-node-next (list-node-next prev))
           (set! prev (list-node-next prev))
           (loop)))
       (define last (list-node-next prev))
       (set-list-node-next! prev #f)
       (set-list-node-next! last head)
       (set! head last))
     head]))
|#

(define/contract (rotate-right head k)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (cond
    [(or (not head) (not (list-node-next head))) head]
    [else
     (define tail head)
     (define len 1)
     (let loop ()
       (when (list-node-next tail)
         (set! tail (list-node-next tail))
         (set! len (add1 len))
         (loop)))
     (define steps (modulo k len))
     (cond
       [(= steps 0) head]
       [else
        (set-list-node-next! tail head)
        (define new-tail head)
        (for ([_ (in-range (- len steps 1))])
          (set! new-tail (list-node-next new-tail)))
        (define new-head (list-node-next new-tail))
        (set-list-node-next! new-tail #f)
        new-head])]))