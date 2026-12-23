#|
Brute Force

(define/contract (count-good-arrays nums)
  (-> (listof exact-integer?) exact-integer?)
  (define (go l prev)
    (if (null? l)
        1
        (modulo (for/sum ([v (in-range 1 (+ (car l) 1))] #:when (or (= prev 0) (<= (abs (- v prev)) 1)))
                  (go (cdr l) v))
                1000000007)))
  (go nums 0))
|#

(define/contract (count-good-arrays nums)
  (-> (listof exact-integer?) exact-integer?)
  (define m 1000000007)
  (define start (for/vector ([v 102]) (if (and (>= v 1) (<= v (car nums))) 1 0)))
  (define dp
    (for/fold ([dp start]) ([x (cdr nums)])
      (for/vector ([v 102])
        (if (and (>= v 1) (<= v x))
            (modulo (+ (vector-ref dp (- v 1)) (vector-ref dp v) (vector-ref dp (+ v 1))) m)
            0))))
  (modulo (for/sum ([x dp]) x) m))
