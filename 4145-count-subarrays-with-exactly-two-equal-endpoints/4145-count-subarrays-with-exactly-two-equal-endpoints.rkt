#|
Brute Force

(define/contract (count-subarrays nums)
  (-> (listof exact-integer?) exact-integer?)
  (let loop ([l nums] [c 0])
    (if (null? l)
        c
        (loop (cdr l) (if (member (car l) (cdr l)) (+ c 1) c)))))
|#

(define/contract (count-subarrays nums)
  (-> (listof exact-integer?) exact-integer?)
  (define seen (make-hash))
  (for/sum ([x nums])
    (if (hash-ref seen x #f)
        1
        (begin (hash-set! seen x #t) 0))))
