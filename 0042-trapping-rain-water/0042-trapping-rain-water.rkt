#|
Brute Force

(define/contract (trap height)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector height))
  (define n (vector-length v))
  (for/sum ([i n])
    (define left-max (for/fold ([m 0]) ([j (in-range 0 (+ i 1))]) (max m (vector-ref v j))))
    (define right-max (for/fold ([m 0]) ([j (in-range i n)]) (max m (vector-ref v j))))
    (- (min left-max right-max) (vector-ref v i))))
|#

#|
Better Approach

(define/contract (trap height)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector height))
  (define n (vector-length v))
  (define prefix-max (make-vector n 0))
  (define suffix-max (make-vector n 0))
  (vector-set! prefix-max 0 (vector-ref v 0))
  (for ([i (in-range 1 n)])
    (vector-set! prefix-max i (max (vector-ref prefix-max (- i 1)) (vector-ref v i))))
  (vector-set! suffix-max (- n 1) (vector-ref v (- n 1)))
  (for ([i (in-range (- n 2) -1 -1)])
    (vector-set! suffix-max i (max (vector-ref suffix-max (+ i 1)) (vector-ref v i))))
  (for/sum ([i n])
    (- (min (vector-ref prefix-max i) (vector-ref suffix-max i)) (vector-ref v i))))
|#

(define/contract (trap height)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector height))
  (let loop ([left 0] [right (- (vector-length v) 1)] [left-max 0] [right-max 0] [total 0])
    (cond
      [(>= left right) total]
      [(<= (vector-ref v left) (vector-ref v right))
       (if (> left-max (vector-ref v left))
           (loop (+ left 1) right left-max right-max (+ total (- left-max (vector-ref v left))))
           (loop (+ left 1) right (vector-ref v left) right-max total))]
      [(> right-max (vector-ref v right))
       (loop left (- right 1) left-max right-max (+ total (- right-max (vector-ref v right))))]
      [else (loop left (- right 1) left-max (vector-ref v right) total)])))
