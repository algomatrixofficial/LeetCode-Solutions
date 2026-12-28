#|
Brute Force

(define/contract (jump nums)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector nums))
  (define n (vector-length v))
  (define (go i)
    (if (>= i (- n 1))
        0
        (for/fold ([best 1000000000]) ([s (in-range 1 (+ (vector-ref v i) 1))])
          (min best (+ 1 (go (+ i s)))))))
  (go 0))
|#

#|
Better Approach

(define/contract (jump nums)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector nums))
  (define n (vector-length v))
  (define dp (make-vector n 1000000000))
  (vector-set! dp (- n 1) 0)
  (for ([i (in-range (- n 2) -1 -1)])
    (for ([s (in-range 1 (+ (min (vector-ref v i) (- n 1 i)) 1))])
      (vector-set! dp i (min (vector-ref dp i) (+ 1 (vector-ref dp (+ i s)))))))
  (vector-ref dp 0))
|#

(define/contract (jump nums)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector nums))
  (let loop ([i 0] [jumps 0] [stop 0] [far 0])
    (if (>= (+ i 1) (vector-length v))
        jumps
        (let ([far (max far (+ i (vector-ref v i)))])
          (if (= i stop)
              (loop (+ i 1) (+ jumps 1) far far)
              (loop (+ i 1) jumps stop far))))))
