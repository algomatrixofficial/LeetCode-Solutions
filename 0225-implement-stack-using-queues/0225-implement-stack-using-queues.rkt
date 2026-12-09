#|
Brute Force

(define my-stack%
  (class object%
    (super-new)
    (init-field)
    (define q1 '())
    (define q2 '())

    (define/public (push x)
      (set! q1 (append q1 (list x))))

    (define/private (take-last!)
      (let loop ()
        (when (> (length q1) 1)
          (set! q2 (append q2 (list (car q1))))
          (set! q1 (cdr q1))
          (loop)))
      (let ([last (car q1)])
        (set! q1 '())
        last))

    (define/public (pop)
      (let ([last (take-last!)])
        (set! q1 q2)
        (set! q2 '())
        last))

    (define/public (top)
      (let ([last (take-last!)])
        (set! q1 (append q2 (list last)))
        (set! q2 '())
        last))

    (define/public (empty)
      (null? q1))))
|#

#|
Better Approach

(define my-stack%
  (class object%
    (super-new)
    (init-field)
    (define q1 '())
    (define q2 '())

    (define/public (push x)
      (set! q2 (append q2 (list x)))
      (let loop ()
        (unless (null? q1)
          (set! q2 (append q2 (list (car q1))))
          (set! q1 (cdr q1))
          (loop)))
      (set! q1 q2)
      (set! q2 '()))

    (define/public (pop)
      (let ([front (car q1)])
        (set! q1 (cdr q1))
        front))

    (define/public (top)
      (car q1))

    (define/public (empty)
      (null? q1))))
|#

(define my-stack%
  (class object%
    (super-new)
    (init-field)
    (define q '())

    (define/public (push x)
      (set! q (append q (list x)))
      (for ([_ (in-range (sub1 (length q)))])
        (set! q (append (cdr q) (list (car q))))))

    (define/public (pop)
      (let ([front (car q)])
        (set! q (cdr q))
        front))

    (define/public (top)
      (car q))

    (define/public (empty)
      (null? q))))
