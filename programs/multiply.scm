; Deriving multiplication from the lambda calculus
; Church Numerals

; Define Church numeral 0
(define ZERO 
  (lambda (f) 
    (lambda (x) 
      x)))
; Successor: n + 1
(define SUCC 
  (lambda (n) 
    (lambda (f) 
      (lambda (x) 
        (f ((n f) x))))))
; Build numbers using Successor
(define ONE (SUCC ZERO))
(define TWO (SUCC ONE))
(define THREE (SUCC TWO))
(define FOUR (SUCC THREE))
(define FIVE (SUCC FOUR))
; Predecessor: n - 1
(define PRED
  (lambda (n)
    (lambda (f)
      (lambda (x)
        (((n
           (lambda (g)
             (lambda (h)
               (h (g f)))))
          (lambda (u) x))
         (lambda (u) u))))))

; Church Boolean Values
(define TRUE
  (lambda (x)
    (lambda (y)
      x)))

(define FALSE
  (lambda (x)
    (lambda (y)
      y)))

(define ISZERO
  (lambda (n)
    ((n (lambda (x) FALSE)) TRUE)))

; Addition using Successor
(define ADD
  (lambda (m)
    (lambda (n)
      ((m SUCC) n))))

; Y-Combinator
(define Y
  (lambda (f)
    ((lambda (x)
       (f (lambda (v)
            ((x x) v))))
     (lambda (x)
       (f (lambda (v)
            ((x x) v)))))))

; Multiplication using recursion
(define MULT
  (lambda (n)
    (Y
      (lambda (recurse)
        (lambda (m)
          ((((ISZERO m)
              (lambda (ignored) ZERO))
             (lambda (ignored)
               ((ADD n)
                (recurse (PRED m)))))
            ZERO))))))

; Convert Church Numeral to Integer
(define church-to-int
  (lambda (n)
    ((n (lambda (x) (+ x 1))) 0)))

; Test Multiplication
(church-to-int ((MULT ONE) TWO))    ; 2
(church-to-int ((MULT TWO) THREE))  ; 6
(church-to-int ((MULT THREE) FOUR)) ; 12
(church-to-int ((MULT FOUR) FIVE))  ; 20
(church-to-int ((MULT ZERO) FIVE))  ; 0
(church-to-int ((MULT FOUR) THREE)) ; 12