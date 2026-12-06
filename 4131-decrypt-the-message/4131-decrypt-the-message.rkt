#|
Brute Force

(define/contract (decrypt-message s)
  (-> string? string?)
  (string-join
   (for/list ([token (string-split s " ")])
     (define parts (string-split token "#"))
     (define k (modulo (string->number (cadr parts)) 26))
     (list->string
      (for/list ([c (car parts)])
        (for/fold ([x c]) ([_ (in-range k)])
          (if (char=? x #\a) #\z (integer->char (- (char->integer x) 1)))))))
   " "))
|#

#|
Better Approach

(define/contract (decrypt-message s)
  (-> string? string?)
  (string-join
   (for/list ([token (string-split s " ")])
     (define parts (string-split token "#"))
     (define shift (modulo (string->number (cadr parts)) 26))
     (list->string
      (for/list ([c (car parts)])
        (integer->char (+ 97 (modulo (- (char->integer c) 97 shift) 26))))))
   " "))
|#

(define/contract (decrypt-message s)
  (-> string? string?)
  (define n (string-length s))
  (define out (open-output-string))
  (let loop ([i 0] [first #t])
    (when (< i n)
      (define end (let find ([j i]) (if (char=? (string-ref s j) #\#) j (find (+ j 1)))))
      (define-values (shift next)
        (let read ([j (+ end 1)] [k 0])
          (if (and (< j n) (char-numeric? (string-ref s j)))
              (read (+ j 1) (modulo (+ (* k 10) (- (char->integer (string-ref s j)) 48)) 26))
              (values k j))))
      (unless first (write-char #\space out))
      (for ([j (in-range i end)])
        (write-char (integer->char (+ 97 (modulo (- (char->integer (string-ref s j)) 97 shift) 26))) out))
      (loop (+ next 1) #f)))
  (get-output-string out))
