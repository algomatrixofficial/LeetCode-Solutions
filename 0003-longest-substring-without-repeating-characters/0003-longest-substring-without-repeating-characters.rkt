#|
Brute Force

(define/contract (length-of-longest-substring s)
  (-> string? exact-integer?)
  (define n (string-length s))
  (for/fold ([longest 0]) ([left n])
    (define seen (make-hash))
    (let loop ([right left] [longest longest])
      (if (or (= right n) (hash-ref seen (string-ref s right) #f))
          longest
          (begin
            (hash-set! seen (string-ref s right) #t)
            (loop (+ right 1) (max longest (+ (- right left) 1))))))))
|#

#|
Better Approach

(define/contract (length-of-longest-substring s)
  (-> string? exact-integer?)
  (define seen (make-hash))
  (define left 0)
  (for/fold ([longest 0]) ([right (string-length s)])
    (let loop ()
      (when (hash-ref seen (string-ref s right) #f)
        (hash-remove! seen (string-ref s left))
        (set! left (+ left 1))
        (loop)))
    (hash-set! seen (string-ref s right) #t)
    (max longest (+ (- right left) 1))))
|#

(define/contract (length-of-longest-substring s)
  (-> string? exact-integer?)
  (define last (make-hash))
  (define left 0)
  (for/fold ([longest 0]) ([right (string-length s)])
    (define c (string-ref s right))
    (when (>= (hash-ref last c -1) left)
      (set! left (+ (hash-ref last c) 1)))
    (hash-set! last c right)
    (max longest (+ (- right left) 1))))
