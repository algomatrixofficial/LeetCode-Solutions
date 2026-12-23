#|
Brute Force

(define/contract (extremum-ratio-sum nums)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector nums))
  (define n (vector-length v))
  (for/sum ([i n])
    (define-values (mx mn s)
      (for/fold ([mx (vector-ref v i)] [mn (vector-ref v i)] [s 0]) ([j (in-range i n)])
        (define a (max mx (vector-ref v j)))
        (define b (min mn (vector-ref v j)))
        (values a b (+ s (quotient b a)))))
    s))
|#

(define/contract (extremum-ratio-sum nums)
  (-> (listof exact-integer?) exact-integer?)
  (define-values (total run prev)
    (for/fold ([total 0] [run 0] [prev #f]) ([x nums])
      (define r (if (equal? x prev) (+ run 1) 1))
      (values (+ total r) r x)))
  total)
