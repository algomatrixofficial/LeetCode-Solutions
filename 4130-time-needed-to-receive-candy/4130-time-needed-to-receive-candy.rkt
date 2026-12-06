#|
Brute Force

(define/contract (candy-distribution numAdults numChildren)
  (-> exact-integer? exact-integer? exact-integer?)
  (let loop ([adults (make-list numAdults 0)]
             [children (append (make-list numChildren 0) (list 1))]
             [t 0])
    (define for-adults (if (< (length children) 8) (+ 4 (- 8 (length children))) 4))
    (define for-kids (if (< (length adults) for-adults) (+ 8 (- for-adults (length adults))) 8))
    (define take-kids (min for-kids (length children)))
    (if (member 1 (take children take-kids))
        t
        (loop (drop adults (min for-adults (length adults))) (drop children take-kids) (+ t 5)))))
|#

#|
Better Approach

(define/contract (candy-distribution numAdults numChildren)
  (-> exact-integer? exact-integer? exact-integer?)
  (let loop ([adults numAdults] [kids (+ numChildren 1)] [t 0])
    (define kids-get (min kids (+ 8 (max 0 (- 4 adults)))))
    (define adults-get (min adults (+ 4 (max 0 (- 8 kids)))))
    (if (>= kids-get kids)
        t
        (loop (- adults adults-get) (- kids kids-get) (+ t 5)))))
|#

(define/contract (candy-distribution numAdults numChildren)
  (-> exact-integer? exact-integer? exact-integer?)
  (define kids (+ numChildren 1))
  (define bags (min (quotient (+ kids 7) 8) (quotient (+ kids numAdults 11) 12)))
  (* 5 (- bags 1)))
