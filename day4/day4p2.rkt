#lang racket
(require racket/trace)
; wrap below and do for each stream accumulating ans
; 1. for l = 1..n
; 2. a = ['?', ...] (len l)
; 3. for i = 1..n/l
; 4. for j = 1..l
; 5. if (x[i*l+j] != a[j]) skip l
; 6. else a[j] = x[i*l+j]
; 7. ans = min(ans, l)

; load input
(define file-contents
  (port->string (open-input-file "in.txt") #:close? #t))


(define (compare-color bar acc)
  (if (string=? bar "")
      ""
      (let ([a (string-ref acc 0)] [b (string-ref bar 0)])
        (if
          (or (char=? b a) (char=? a #\?) (char=? b #\?))
          (string-append (string (if (char=? b #\?) a b)) (compare-color (substring bar 1) (substring acc 1)))
          "x")
        ))
  )


; check if length is valid
(define (valid? barcode l acc)
  (define newacc (compare-color (substring barcode 0 (min l (string-length barcode))) acc))
  (if (and (> (string-length barcode) 0)
           (string-contains? newacc
                             "x"))
      #f
      (if (> (string-length barcode) l)
          (valid? (substring barcode l (string-length barcode)) l newacc)
          #t)
      )
  )


; find min length for single barcode
(define (single-ans barcode l)
  (if (valid? barcode l (make-string l #\?))
      l
      (single-ans barcode (+ l 1))))

; add up answers for each barcode
(define (accumulate-ans lst)
  (cond
    [(empty? lst) 0]
    [else (+ (single-ans (first lst) 1) (accumulate-ans (rest lst)))]))


; (trace accumulate-ans)
; (trace single-ans)
; (trace valid?)
; (trace compare-color)
(single-ans (string-append* (string-split file-contents)) 1)
