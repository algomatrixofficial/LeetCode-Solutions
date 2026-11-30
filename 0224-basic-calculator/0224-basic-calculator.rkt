#|
Brute Force

(define/contract (calculate s)
  (-> string? exact-integer?)
  (define n (string-length s))
  (define i 0)
  (define (parse)
    (let loop ([res 0] [sign 1])
      (if (>= i n)
          res
          (let ([c (string-ref s i)])
            (cond
              [(char-numeric? c)
               (define num
                 (let read ([num 0])
                   (if (and (< i n) (char-numeric? (string-ref s i)))
                       (let ([d (- (char->integer (string-ref s i)) 48)])
                         (set! i (+ i 1))
                         (read (+ (* num 10) d)))
                       num)))
               (loop (+ res (* sign num)) sign)]
              [(char=? c #\() (set! i (+ i 1)) (loop (+ res (* sign (parse))) sign)]
              [(char=? c #\)) (set! i (+ i 1)) res]
              [(char=? c #\+) (set! i (+ i 1)) (loop res 1)]
              [(char=? c #\-) (set! i (+ i 1)) (loop res -1)]
              [else (set! i (+ i 1)) (loop res sign)])))))
  (parse))
|#

#|
Better Approach

(define/contract (calculate s)
  (-> string? exact-integer?)
  (define n (string-length s))
  (let loop ([i 0] [signs '(1)] [sign 1] [res 0])
    (if (>= i n)
        res
        (let ([c (string-ref s i)])
          (cond
            [(char=? c #\+) (loop (+ i 1) signs (car signs) res)]
            [(char=? c #\-) (loop (+ i 1) signs (- (car signs)) res)]
            [(char=? c #\() (loop (+ i 1) (cons sign signs) sign res)]
            [(char=? c #\)) (loop (+ i 1) (cdr signs) sign res)]
            [(char-numeric? c)
             (let read ([j i] [num 0])
               (if (and (< j n) (char-numeric? (string-ref s j)))
                   (read (+ j 1) (+ (* num 10) (- (char->integer (string-ref s j)) 48)))
                   (loop j signs sign (+ res (* sign num)))))]
            [else (loop (+ i 1) signs sign res)])))))
|#

(define/contract (calculate s)
  (-> string? exact-integer?)
  (define-values (res sign num st)
    (for/fold ([res 0] [sign 1] [num 0] [st '()]) ([c (in-string s)])
      (cond
        [(char-numeric? c) (values res sign (+ (* num 10) (- (char->integer c) 48)) st)]
        [(char=? c #\+) (values (+ res (* sign num)) 1 0 st)]
        [(char=? c #\-) (values (+ res (* sign num)) -1 0 st)]
        [(char=? c #\() (values 0 1 0 (list* sign res st))]
        [(char=? c #\))
         (values (+ (* (+ res (* sign num)) (car st)) (cadr st)) 1 0 (cddr st))]
        [else (values res sign num st)])))
  (+ res (* sign num)))
