#|
Brute Force

(define/contract (extremum-ratio-sum nums)
  (-> (listof exact-integer?) flonum?)
  (define v (list->vector nums))
  (define n (vector-length v))
  (exact->inexact
   (for*/sum ([i n] [j (in-range i n)])
     (define sub (for/list ([k (in-range i (+ j 1))]) (vector-ref v k)))
     (/ (apply max sub) (apply min sub)))))
|#

(define/contract (extremum-ratio-sum nums)
  (-> (listof exact-integer?) flonum?)
  (define v (list->vector nums))
  (define n (vector-length v))
  (for/fold ([total 0.0]) ([i n])
    (define-values (mx mn s)
      (for/fold ([mx (vector-ref v i)] [mn (vector-ref v i)] [s 0.0]) ([j (in-range i n)])
        (define a (max mx (vector-ref v j)))
        (define b (min mn (vector-ref v j)))
        (values a b (+ s (exact->inexact (/ a b))))))
    (+ total s)))
