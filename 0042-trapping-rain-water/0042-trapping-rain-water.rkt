#|
Brute Force

(define/contract (trap height)
  (-> (listof exact-integer?) exact-integer?)
  (define h (list->vector height))
  (define n (vector-length h))
  (for/sum ([i (in-range n)])
    (define left-max (for/fold ([m 0]) ([j (in-range 0 (add1 i))]) (max m (vector-ref h j))))
    (define right-max (for/fold ([m 0]) ([j (in-range i n)]) (max m (vector-ref h j))))
    (- (min left-max right-max) (vector-ref h i))))
|#

#|
Better Approach

(define/contract (trap height)
  (-> (listof exact-integer?) exact-integer?)
  (define h (list->vector height))
  (define n (vector-length h))
  (define prefix-max (make-vector n 0))
  (define suffix-max (make-vector n 0))
  (vector-set! prefix-max 0 (vector-ref h 0))
  (for ([i (in-range 1 n)])
    (vector-set! prefix-max i (max (vector-ref prefix-max (sub1 i)) (vector-ref h i))))
  (vector-set! suffix-max (sub1 n) (vector-ref h (sub1 n)))
  (for ([i (in-range (- n 2) -1 -1)])
    (vector-set! suffix-max i (max (vector-ref suffix-max (add1 i)) (vector-ref h i))))
  (for/sum ([i (in-range n)])
    (- (min (vector-ref prefix-max i) (vector-ref suffix-max i)) (vector-ref h i))))
|#

(define/contract (trap height)
  (-> (listof exact-integer?) exact-integer?)
  (define h (list->vector height))
  (let loop ([left 0] [right (sub1 (vector-length h))] [left-max 0] [right-max 0] [total 0])
    (cond
      [(>= left right) total]
      [(<= (vector-ref h left) (vector-ref h right))
       (define hl (vector-ref h left))
       (if (> left-max hl)
           (loop (add1 left) right left-max right-max (+ total (- left-max hl)))
           (loop (add1 left) right hl right-max total))]
      [else
       (define hr (vector-ref h right))
       (if (> right-max hr)
           (loop left (sub1 right) left-max right-max (+ total (- right-max hr)))
           (loop left (sub1 right) left-max hr total))])))