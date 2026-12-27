#|
Brute Force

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
|#

(define/contract (extremum-ratio-sum nums)
  (-> (listof exact-integer?) flonum?)
  (define a (list->vector nums))
  (define (solve lo hi)
    (if (= lo hi)
        1.0
        (let* ([mid (quotient (+ lo hi) 2)]
               [base (+ (solve lo mid) (solve (+ mid 1) hi))]
               [m (- hi mid)]
               [rmx (make-vector m 0)]
               [rmn (make-vector m 0)]
               [pmx (make-vector (+ m 1) 0.0)]
               [pinv (make-vector (+ m 1) 0.0)]
               [prat (make-vector (+ m 1) 0.0)])
          (for/fold ([cx 0] [cn +inf.0]) ([t m])
            (define v (vector-ref a (+ mid 1 t)))
            (define x (max cx v))
            (define y (if (< v cn) v cn))
            (vector-set! rmx t x)
            (vector-set! rmn t y)
            (vector-set! pmx (+ t 1) (+ (vector-ref pmx t) (exact->inexact x)))
            (vector-set! pinv (+ t 1) (+ (vector-ref pinv t) (/ 1.0 y)))
            (vector-set! prat (+ t 1) (+ (vector-ref prat t) (/ (exact->inexact x) y)))
            (values x y))
          (define tail (vector-ref prat m))
          (define-values (res lx ln p1 p2)
            (for/fold ([res base] [lx 0] [ln +inf.0] [p1 0] [p2 0]) ([i (in-range mid (- lo 1) -1)])
              (define v (vector-ref a i))
              (define nx (max lx v))
              (define nn (if (< v ln) v ln))
              (define q1 (let loop ([k p1]) (if (and (< k m) (<= (vector-ref rmx k) nx)) (loop (+ k 1)) k)))
              (define q2 (let loop ([k p2]) (if (and (< k m) (>= (vector-ref rmn k) nn)) (loop (+ k 1)) k)))
              (define x (min q1 q2))
              (define y (max q1 q2))
              (define fx (exact->inexact nx))
              (define fn (exact->inexact nn))
              (define middle
                (if (< q1 q2)
                    (/ (- (vector-ref pmx y) (vector-ref pmx x)) fn)
                    (* fx (- (vector-ref pinv y) (vector-ref pinv x)))))
              (values (+ res (/ (* x fx) fn) middle (- tail (vector-ref prat y))) nx nn q1 q2)))
          res)))
  (solve 0 (- (vector-length a) 1)))
