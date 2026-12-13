; edge cases
(* -1 0)                            ; -0 
(if (quote ()) 1 2)                 ; 1  (empty list is true)
(/ 1 0)                             ; inf (no error)
(+ 1 2 3)                           ; 3 (extra argument is silently ignored)
(* 2 3 7)                           ; 6
(+ #t 1)                            ; 2  (no type checking)

; scope
((lambda (x x) x)1 3)               ; 3

; odd names and shapes
(define 1+ (lambda (n) (+ n 1)))
(1+ 3)                              ; 4
(define class 5)
class                               ; 5  (python keyword)
''a                                 ; (quote a)
