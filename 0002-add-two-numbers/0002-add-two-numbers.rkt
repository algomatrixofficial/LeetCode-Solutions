#|
Brute Force

(define/contract (add-two-numbers l1 l2)
  (-> (or/c list-node? #f) (or/c list-node? #f) (or/c list-node? #f))
  (define (to-num l place)
    (if l (+ (* (list-node-val l) place) (to-num (list-node-next l) (* place 10))) 0))
  (define total (+ (to-num l1 1) (to-num l2 1)))
  (let build ([n total])
    (define node (make-list-node (remainder n 10)))
    (when (>= n 10) (set-list-node-next! node (build (quotient n 10))))
    node))
|#

#|
Better Approach

(define/contract (add-two-numbers l1 l2)
  (-> (or/c list-node? #f) (or/c list-node? #f) (or/c list-node? #f))
  (define (digits l) (if l (cons (list-node-val l) (digits (list-node-next l))) '()))
  (define (add a b carry)
    (cond [(and (null? a) (null? b)) (if (> carry 0) (list carry) '())]
          [else
           (define s (+ (if (null? a) 0 (car a)) (if (null? b) 0 (car b)) carry))
           (cons (remainder s 10) (add (if (null? a) '() (cdr a)) (if (null? b) '() (cdr b)) (quotient s 10)))]))
  (foldr (lambda (d next) (let ([n (make-list-node d)]) (set-list-node-next! n next) n))
         #f
         (add (digits l1) (digits l2) 0)))
|#

(define/contract (add-two-numbers l1 l2)
  (-> (or/c list-node? #f) (or/c list-node? #f) (or/c list-node? #f))
  (define dummy (make-list-node 0))
  (let loop ([a l1] [b l2] [carry 0] [tail dummy])
    (when (or a b (> carry 0))
      (define s (+ (if a (list-node-val a) 0) (if b (list-node-val b) 0) carry))
      (define node (make-list-node (remainder s 10)))
      (set-list-node-next! tail node)
      (loop (and a (list-node-next a)) (and b (list-node-next b)) (quotient s 10) node)))
  (list-node-next dummy))
