#|
Brute Force

(define/contract (cherry-pickup grid)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define g (list->vector (map list->vector grid)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define (best r c1 c2)
    (cond
      [(or (< c1 0) (>= c1 n) (< c2 0) (>= c2 n)) -1000000000]
      [else
       (define row (vector-ref g r))
       (define here (if (= c1 c2) (vector-ref row c1) (+ (vector-ref row c1) (vector-ref row c2))))
       (if (= r (- m 1))
           here
           (+ here (for*/fold ([b -1000000000]) ([d1 '(-1 0 1)] [d2 '(-1 0 1)])
                     (max b (best (+ r 1) (+ c1 d1) (+ c2 d2))))))]))
  (best 0 0 (- n 1)))
|#

#|
Better Approach

(define/contract (cherry-pickup grid)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define g (list->vector (map list->vector grid)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define memo (make-hash))
  (define (best r c1 c2)
    (cond
      [(or (< c1 0) (>= c1 n) (< c2 0) (>= c2 n)) -1000000000]
      [else
       (hash-ref! memo (list r c1 c2)
                  (lambda ()
                    (define row (vector-ref g r))
                    (define here (if (= c1 c2) (vector-ref row c1) (+ (vector-ref row c1) (vector-ref row c2))))
                    (if (= r (- m 1))
                        here
                        (+ here (for*/fold ([b -1000000000]) ([d1 '(-1 0 1)] [d2 '(-1 0 1)])
                                  (max b (best (+ r 1) (+ c1 d1) (+ c2 d2))))))))]))
  (best 0 0 (- n 1)))
|#

(define/contract (cherry-pickup grid)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define n (length (car grid)))
  (define neg -1000000000)
  (define top (list->vector (car grid)))
  (define start (for*/vector ([c1 n] [c2 n])
                  (if (and (= c1 0) (= c2 (- n 1)))
                      (+ (vector-ref top 0) (if (> n 1) (vector-ref top (- n 1)) 0))
                      neg)))
  (define final
    (for/fold ([dp start]) ([row (cdr grid)])
      (define t (list->vector row))
      (for*/vector ([c1 n] [c2 n])
        (define prev
          (for*/fold ([b neg]) ([p1 (in-range (max 0 (- c1 1)) (min n (+ c1 2)))]
                                [p2 (in-range (max 0 (- c2 1)) (min n (+ c2 2)))])
            (max b (vector-ref dp (+ (* p1 n) p2)))))
        (if (= prev neg)
            neg
            (+ prev (if (= c1 c2) (vector-ref t c1) (+ (vector-ref t c1) (vector-ref t c2))))))))
  (max 0 (for/fold ([b neg]) ([v final]) (max b v))))
