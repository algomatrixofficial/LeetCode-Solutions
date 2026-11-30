#|
Brute Force

(define/contract (is-palindrome head)
  (-> (or/c list-node? #f) boolean?)
  (define v (let loop ([p head]) (if p (cons (list-node-val p) (loop (list-node-next p))) '())))
  (equal? v (reverse v)))
|#

#|
Better Approach

(define/contract (is-palindrome head)
  (-> (or/c list-node? #f) boolean?)
  (define st (let loop ([p head] [acc '()]) (if p (loop (list-node-next p) (cons (list-node-val p) acc)) acc)))
  (let loop ([p head] [st st])
    (cond
      [(not p) #t]
      [(not (= (list-node-val p) (car st))) #f]
      [else (loop (list-node-next p) (cdr st))])))
|#

(define/contract (is-palindrome head)
  (-> (or/c list-node? #f) boolean?)
  (define slow
    (let loop ([s head] [f head])
      (if (and f (list-node-next f))
          (loop (list-node-next s) (list-node-next (list-node-next f)))
          s)))
  (define second
    (let loop ([cur slow] [prev #f])
      (if cur
          (let ([nxt (list-node-next cur)])
            (set-list-node-next! cur prev)
            (loop nxt cur))
          prev)))
  (let loop ([a head] [b second])
    (cond
      [(not b) #t]
      [(not (= (list-node-val a) (list-node-val b))) #f]
      [else (loop (list-node-next a) (list-node-next b))])))
