#|
Brute Force

(define/contract (decode-string s)
  (-> string? string?)
  (define m (regexp-match-positions #rx"([0-9]+)\\[([a-z]*)\\]" s))
  (if (not m)
      s
      (let* ([whole (first m)] [kp (second m)] [ip (third m)]
             [k (string->number (substring s (car kp) (cdr kp)))]
             [inner (substring s (car ip) (cdr ip))])
        (decode-string
         (string-append (substring s 0 (car whole))
                        (apply string-append (make-list k inner))
                        (substring s (cdr whole)))))))
|#

#|
Better Approach

(define/contract (decode-string s)
  (-> string? string?)
  (define n (string-length s))
  (define i 0)
  (define (decode)
    (let loop ([acc '()])
      (cond
        [(or (>= i n) (char=? (string-ref s i) #\])) (apply string-append (reverse acc))]
        [(char-numeric? (string-ref s i))
         (define k
           (let read ([k 0])
             (if (char-numeric? (string-ref s i))
                 (let ([d (- (char->integer (string-ref s i)) 48)]) (set! i (+ i 1)) (read (+ (* k 10) d)))
                 k)))
         (set! i (+ i 1))
         (define inner (decode))
         (set! i (+ i 1))
         (loop (cons (apply string-append (make-list k inner)) acc))]
        [else
         (define c (string (string-ref s i)))
         (set! i (+ i 1))
         (loop (cons c acc))])))
  (decode))
|#

(define/contract (decode-string s)
  (-> string? string?)
  (define-values (cur k stack)
    (for/fold ([cur ""] [k 0] [stack '()]) ([c (in-string s)])
      (cond
        [(char-numeric? c) (values cur (+ (* k 10) (- (char->integer c) 48)) stack)]
        [(char=? c #\[) (values "" 0 (cons (cons cur k) stack))]
        [(char=? c #\])
         (define top (car stack))
         (values (string-append (car top) (apply string-append (make-list (cdr top) cur))) 0 (cdr stack))]
        [else (values (string-append cur (string c)) k stack)])))
  cur)
