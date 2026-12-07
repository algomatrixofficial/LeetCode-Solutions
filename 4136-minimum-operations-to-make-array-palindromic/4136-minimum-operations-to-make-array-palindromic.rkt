#|
Brute Force

(define/contract (min-operations nums)
  (-> (listof exact-integer?) exact-integer?)
  (let loop ([a nums] [ops 0])
    (define half (quotient (length a) 2))
    (define bad
      (for/first ([x (take a half)] [y (take (reverse a) half)] #:unless (= x y))
        (cons x y)))
    (if bad
        (loop (map (lambda (v) (if (= v (car bad)) (cdr bad) v)) a) (+ ops 1))
        ops)))
|#

#|
Better Approach

(define/contract (min-operations nums)
  (-> (listof exact-integer?) exact-integer?)
  (define half (quotient (length nums) 2))
  (define adj (make-hash))
  (for ([x (take nums half)] [y (take (reverse nums) half)] #:unless (= x y))
    (hash-update! adj x (lambda (l) (cons y l)) '())
    (hash-update! adj y (lambda (l) (cons x l)) '()))
  (define seen (make-hash))
  (for/fold ([ops 0]) ([start (hash-keys adj)] #:unless (hash-has-key? seen start))
    (hash-set! seen start #t)
    (define size
      (let dfs ([stack (list start)] [size 0])
        (if (null? stack)
            size
            (let* ([v (car stack)]
                   [next (for/list ([w (hash-ref adj v)] #:unless (hash-has-key? seen w))
                           (hash-set! seen w #t)
                           w)])
              (dfs (append next (cdr stack)) (+ size 1))))))
    (+ ops (- size 1))))
|#

(define/contract (min-operations nums)
  (-> (listof exact-integer?) exact-integer?)
  (define parent (make-hash))
  (define (find x)
    (define p (hash-ref parent x x))
    (if (= p x)
        x
        (let ([root (find p)])
          (hash-set! parent x root)
          root)))
  (define half (quotient (length nums) 2))
  (for/fold ([ops 0]) ([x (take nums half)] [y (take (reverse nums) half)])
    (define a (find x))
    (define b (find y))
    (cond [(= a b) ops]
          [else (hash-set! parent a b) (+ ops 1)])))
