#|
Brute Force

(define/contract (rearrange-array nums k)
  (-> (listof exact-integer?) exact-integer? (listof exact-integer?))
  (define (build rest sum)
    (if (null? rest)
        '()
        (for/or ([x rest] [i (in-naturals)])
          (and (not (= (+ sum x) k))
               (let ([tail (build (append (take rest i) (drop rest (+ i 1))) (+ sum x))])
                 (and tail (cons x tail)))))))
  (or (build nums 0) '()))
|#

#|
Better Approach

(define/contract (rearrange-array nums k)
  (-> (listof exact-integer?) exact-integer? (listof exact-integer?))
  (define (valid? a)
    (let loop ([a a] [sum 0])
      (cond [(null? a) #t]
            [(= (+ sum (car a)) k) #f]
            [else (loop (cdr a) (+ sum (car a)))])))
  (define a (sort nums <))
  (define n (length a))
  (define v (list->vector a))
  (define swaps
    (for*/list ([i (in-range n)] [j (in-range (+ i 1) n)])
      (define w (vector-copy v))
      (vector-set! w i (vector-ref v j))
      (vector-set! w j (vector-ref v i))
      (vector->list w)))
  (define moves
    (for/list ([j (in-range n)])
      (append (take a j) (drop a (+ j 1)) (list (list-ref a j)))))
  (or (findf valid? (cons a (append swaps moves))) '()))
|#

(define/contract (rearrange-array nums k)
  (-> (listof exact-integer?) exact-integer? (listof exact-integer?))
  (define v (list->vector (sort nums <)))
  (define n (vector-length v))
  (define hit
    (let loop ([i 0] [sum 0])
      (cond [(= i n) #f]
            [(= (+ sum (vector-ref v i)) k) i]
            [(> (+ sum (vector-ref v i)) k) #f]
            [else (loop (+ i 1) (+ sum (vector-ref v i)))])))
  (cond
    [(= (for/sum ([x v]) x) k) '()]
    [(not hit) (vector->list v)]
    [else
     (define x (vector-ref v hit))
     (define later (for/first ([j (in-range (+ hit 1) n)] #:when (not (= (vector-ref v j) x))) j))
     (define earlier (for/first ([j (in-range 0 hit)] #:when (not (= (vector-ref v j) x))) j))
     (cond
       [later
        (vector-set! v hit (vector-ref v later))
        (vector-set! v later x)
        (vector->list v)]
       [earlier
        (define a (vector->list v))
        (append (take a earlier) (drop a (+ earlier 1)) (list (vector-ref v earlier)))]
       [else '()])]))
