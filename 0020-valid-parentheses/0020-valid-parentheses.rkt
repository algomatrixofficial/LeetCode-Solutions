#|
Brute Force

(define/contract (is-valid s)
  (-> string? boolean?)
  (let loop ([s s])
    (define i
      (for/first ([i (in-range (- (string-length s) 1))]
                  #:when (member (substring s i (+ i 2)) '("()" "[]" "{}")))
        i))
    (if i
        (loop (string-append (substring s 0 i) (substring s (+ i 2))))
        (= (string-length s) 0))))
|#

#|
Better Approach

(define/contract (is-valid s)
  (-> string? boolean?)
  (let loop ([chars (string->list s)] [stack '()])
    (cond
      [(null? chars) (null? stack)]
      [(memv (car chars) '(#\( #\[ #\{)) (loop (cdr chars) (cons (car chars) stack))]
      [(null? stack) #f]
      [(member (string (car stack) (car chars)) '("()" "[]" "{}")) (loop (cdr chars) (cdr stack))]
      [else #f])))
|#

(define/contract (is-valid s)
  (-> string? boolean?)
  (and (even? (string-length s))
       (let loop ([chars (string->list s)] [stack '()])
         (cond
           [(null? chars) (null? stack)]
           [(char=? (car chars) #\() (loop (cdr chars) (cons #\) stack))]
           [(char=? (car chars) #\[) (loop (cdr chars) (cons #\] stack))]
           [(char=? (car chars) #\{) (loop (cdr chars) (cons #\} stack))]
           [(and (pair? stack) (char=? (car stack) (car chars))) (loop (cdr chars) (cdr stack))]
           [else #f]))))
