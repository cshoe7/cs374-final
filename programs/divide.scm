;;; Deriving division from the lambda calculus.

;;; 1. Booleans: a boolean chooses between two things.
(define TRUE  (lambda (a) (lambda (b) a)))
(define FALSE (lambda (a) (lambda (b) b)))
(define AND   (lambda (p) (lambda (q) ((p q) FALSE))))
(define ID (lambda (x) x))
(define IF (lambda (c) (lambda (then) (lambda (else) (((c then) else) ID)))))

;;; 2. Church numerals: n means "apply f to x, n times".
(define ZERO (lambda (f) (lambda (x) x)))
(define SUCC (lambda (n) (lambda (f) (lambda (x) (f ((n f) x))))))

;;; 3. Pairs: remember two values, then pick one with a selector.
(define PAIR (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))
(define FST  (lambda (p) (p TRUE)))
(define SND  (lambda (p) (p FALSE)))

;;; 4. Predecessor: step (a, b) -> (b, b+1), starting at (0, 0).
;;; After n steps the first slot holds n-1.
(define STEP (lambda (p) ((PAIR (SND p)) (SUCC (SND p)))))
(define PRED (lambda (n) (FST ((n STEP) ((PAIR ZERO) ZERO)))))

;;; 5. Subtraction: apply PRED to m, n times. It stops at zero.
(define SUB (lambda (m) (lambda (n) ((n PRED) m))))

;;; 6. Comparison: m <= n exactly when m - n = 0.
(define ISZERO (lambda (n) ((n (lambda (_) FALSE)) TRUE)))
(define LEQ    (lambda (m) (lambda (n) (ISZERO ((SUB m) n)))))

;;; 7. Recursion: the Y combinator, Y = \f.(\x.f (x x)) (\x.f (x x)).
;;; Written literally, eager Scheme would expand (x x) forever, so we
;;; delay it in a lambda.
(define Y
  (lambda (f)
    ((lambda (x) (f (lambda (_) (x x))))
     (lambda (x) (f (lambda (_) (x x)))))))

;;; 8. Division by repeated subtraction:
;;; n / d = 1 + (n - d) / d    if d <= n
;;; n / d = 0                  otherwise
;;; Dividing by zero never terminates, since 0 <= n always holds.
(define DIV
  (Y (lambda (div)
       (lambda (n)
         (lambda (d)
           (((IF ((LEQ d) n))
             (lambda (_) (SUCC (((div ID) ((SUB n) d)) d))))
            (lambda (_) ZERO)))))))

;;; The remainder follows from the same recursion.
(define MOD
  (Y (lambda (mod)
       (lambda (n)
         (lambda (d)
           (((IF ((LEQ d) n))
             (lambda (_) (((mod ID) ((SUB n) d)) d)))
            (lambda (_) n)))))))

;;; Testing
(define TWO   (SUCC (SUCC ZERO)))
(define THREE (SUCC TWO))
(define SEVEN (SUCC (SUCC (SUCC (SUCC THREE)))))

(define INC (lambda (k) (+ k 1)))

((((DIV SEVEN) TWO) INC) 0)    ; 3
((((MOD SEVEN) TWO) INC) 0)    ; 1
((((DIV SEVEN) THREE) INC) 0)  ; 2
((((MOD SEVEN) THREE) INC) 0)  ; 1