#|
Brute Force

(define/contract (count-subarrays nums)
  (-> (listof exact-integer?) exact-integer?)
  (let loop ([l nums] [acc 0])
    (if (null? l)
        acc
        (let-values ([(a g c)
                      (for/fold ([a (car l)] [g (car l)] [c 0]) ([x l])
                        (define na (bitwise-and a x))
                        (define ng (gcd g x))
                        (values na ng (if (= na ng) (+ c 1) c)))])
          (loop (cdr l) (+ acc c))))))
|#

(define/contract (count-subarrays nums)
  (-> (listof exact-integer?) exact-integer?)
  (define (merge gs)
    (cond
      [(or (null? gs) (null? (cdr gs))) gs]
      [else
       (define p (car gs))
       (define q (cadr gs))
       (if (and (= (vector-ref p 0) (vector-ref q 0)) (= (vector-ref p 1) (vector-ref q 1)))
           (merge (cons (vector (vector-ref p 0) (vector-ref p 1) (vector-ref q 2) (vector-ref p 3)) (cddr gs)))
           (cons p (merge (cdr gs))))]))
  (define-values (groups j count)
    (for/fold ([groups '()] [j 0] [count 0]) ([x nums])
      (define updated
        (for/list ([gr groups])
          (vector (bitwise-and (vector-ref gr 0) x) (gcd (vector-ref gr 1) x) (vector-ref gr 2) (vector-ref gr 3))))
      (define merged (merge (cons (vector x x j j) updated)))
      (define good
        (for/sum ([gr merged] #:when (= (vector-ref gr 0) (vector-ref gr 1)))
          (+ (- (vector-ref gr 3) (vector-ref gr 2)) 1)))
      (values merged (+ j 1) (+ count good))))
  count)
