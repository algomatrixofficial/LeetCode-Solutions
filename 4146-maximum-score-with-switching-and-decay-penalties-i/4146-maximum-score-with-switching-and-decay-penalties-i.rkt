#|
Brute Force

(define/contract (max-score events transitionCost decay)
  (-> (listof (listof exact-integer?)) (listof (listof exact-integer?)) (listof exact-integer?) exact-integer?)
  (define ev (list->vector (map list->vector events)))
  (define tc (list->vector (map list->vector transitionCost)))
  (define dc (list->vector decay))
  (define n (vector-length ev))
  (define (go i s run)
    (if (= i n)
        0
        (for/fold ([best -inf.0] #:result (inexact->exact best)) ([c 3])
          (define pen (if (= c s) (* (vector-ref dc c) run) (vector-ref (vector-ref tc s) c)))
          (max best (+ (- (vector-ref (vector-ref ev i) c) pen) (go (+ i 1) c (if (= c s) (+ run 1) 1)))))))
  (apply max (for/list ([s 3]) (+ (vector-ref (vector-ref ev 0) s) (go 1 s 1)))))
|#

(define/contract (max-score events transitionCost decay)
  (-> (listof (listof exact-integer?)) (listof (listof exact-integer?)) (listof exact-integer?) exact-integer?)
  (define tc (list->vector (map list->vector transitionCost)))
  (define dc (list->vector decay))
  (define final
    (for/fold ([rows (for/list ([v (car events)]) (list v))]) ([ev (cdr events)])
      (define mx (map (lambda (r) (apply max r)) rows))
      (for/list ([s 3] [row rows] [e ev])
        (define d (vector-ref dc s))
        (define stay (for/list ([v row] [k (in-naturals 1)]) (+ (- v (* d k)) e)))
        (define sw (apply max (for/list ([p 3] [m mx] #:unless (= p s)) (- m (vector-ref (vector-ref tc p) s)))))
        (cons (+ sw e) stay))))
  (apply max (map (lambda (r) (apply max r)) final)))
