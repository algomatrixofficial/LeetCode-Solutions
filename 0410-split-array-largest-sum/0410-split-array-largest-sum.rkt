#|
Brute Force

(define/contract (split-array nums k)
  (-> (listof exact-integer?) exact-integer? exact-integer?)
  (if (= k 1)
      (apply + nums)
      (for/fold ([best +inf.0] #:result (inexact->exact best))
                ([cut (in-range 1 (+ (- (length nums) k) 2))])
        (min best (max (apply + (take nums cut)) (split-array (drop nums cut) (- k 1)))))))
|#

#|
Better Approach

(define/contract (split-array nums k)
  (-> (listof exact-integer?) exact-integer? exact-integer?)
  (define v (list->vector nums))
  (define n (vector-length v))
  (define pre (make-vector (+ n 1) 0))
  (for ([i n]) (vector-set! pre (+ i 1) (+ (vector-ref pre i) (vector-ref v i))))
  (define inf (expt 2 60))
  (define dp (for/vector ([p (+ k 1)]) (make-vector (+ n 1) inf)))
  (vector-set! (vector-ref dp 0) 0 0)
  (for* ([p (in-range 1 (+ k 1))] [i (in-range 1 (+ n 1))] [j (in-range (- p 1) i)])
    (define prev (vector-ref (vector-ref dp (- p 1)) j))
    (when (< prev inf)
      (vector-set! (vector-ref dp p) i
                   (min (vector-ref (vector-ref dp p) i)
                        (max prev (- (vector-ref pre i) (vector-ref pre j)))))))
  (vector-ref (vector-ref dp k) n))
|#

(define/contract (split-array nums k)
  (-> (listof exact-integer?) exact-integer? exact-integer?)
  (define (can-split limit)
    (define-values (parts sum)
      (for/fold ([parts 1] [sum 0]) ([x nums])
        (if (> (+ sum x) limit) (values (+ parts 1) x) (values parts (+ sum x)))))
    (<= parts k))
  (let loop ([lo (apply max nums)] [hi (apply + nums)])
    (if (>= lo hi)
        lo
        (let ([mid (quotient (+ lo hi) 2)])
          (if (can-split mid) (loop lo mid) (loop (+ mid 1) hi))))))
