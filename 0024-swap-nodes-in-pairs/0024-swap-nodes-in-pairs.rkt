#|
Brute Force

(define/contract (swap-pairs head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (define (to-list n) (if n (cons (list-node-val n) (to-list (list-node-next n))) '()))
  (define (swap l) (if (and (pair? l) (pair? (cdr l))) (list* (cadr l) (car l) (swap (cddr l))) l))
  (foldr (lambda (x next) (list-node x next)) #f (swap (to-list head))))
|#

#|
Better Approach

(define/contract (swap-pairs head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (if (and head (list-node-next head))
      (let ([second (list-node-next head)])
        (set-list-node-next! head (swap-pairs (list-node-next second)))
        (set-list-node-next! second head)
        second)
      head))
|#

(define/contract (swap-pairs head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (define dummy (list-node 0 head))
  (let loop ([prev dummy])
    (define a (list-node-next prev))
    (when (and a (list-node-next a))
      (define b (list-node-next a))
      (set-list-node-next! a (list-node-next b))
      (set-list-node-next! b a)
      (set-list-node-next! prev b)
      (loop a)))
  (list-node-next dummy))
