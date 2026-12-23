#|
Brute Force

(define/contract (transpose matrix)
  (-> (listof (listof exact-integer?)) (listof (listof exact-integer?)))
  (define n (length (car matrix)))
  (for/list ([col n])
    (append* (for/list ([row matrix])
               (for/list ([v row] [j (in-naturals)] #:when (= j col)) v)))))
|#

#|
Better Approach

(define/contract (transpose matrix)
  (-> (listof (listof exact-integer?)) (listof (listof exact-integer?)))
  (define n (length (car matrix)))
  (for/list ([j n])
    (for/list ([row matrix]) (list-ref row j))))
|#

(define/contract (transpose matrix)
  (-> (listof (listof exact-integer?)) (listof (listof exact-integer?)))
  (apply map list matrix))
