#|
Brute Force

(define/contract (remove-elements head val)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define (to-list n) (if n (cons (list-node-val n) (to-list (list-node-next n))) '()))
  (foldr (lambda (x next) (list-node x next)) #f (filter (lambda (x) (not (= x val))) (to-list head))))
|#

#|
Better Approach

(define/contract (remove-elements head val)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (cond
    [(not head) #f]
    [else
     (set-list-node-next! head (remove-elements (list-node-next head) val))
     (if (= (list-node-val head) val) (list-node-next head) head)]))
|#

(define/contract (remove-elements head val)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define dummy (list-node 0 head))
  (let loop ([cur dummy])
    (define nxt (list-node-next cur))
    (when nxt
      (if (= (list-node-val nxt) val)
          (begin (set-list-node-next! cur (list-node-next nxt)) (loop cur))
          (loop nxt))))
  (list-node-next dummy))
