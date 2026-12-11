# Overview  
We built an Interpreter for the Scheme language. Scheme is what’s known as a Functional Language, which is a programming language made up of individual, composable functions rather than the imperative, line by line structure that characterizes most modern languages. Each variable, conditional and structure can be expressed using nested function calls. Think of the function composition seen in Calculus:

$f(x)\ =\ 3x+5$  
$g(y)\ =\ 2y$  
$g(f(x))=\ 2(3x+5)$

Scheme uses this same concept to produce programs that are idempotent, infinitely parallelizable, immutable. 

# Language Tour  
Scheme is made up of lists with parameters that are read from left to right. Each statement prints its output on its own line, and each statement is written inside a list in prefix form: the operator comes first, then its arguments. Comments are denoted by a semicolon, so anything after it won’t be seen by the code:

```
; this whole line is ignored
(+ 1 2)			 ; prints 3
```

## Numbers and Booleans   
Numbers can be negative and have a decimal point. They evaluate themselves. Booleans are the structure for true and false. Comparisons produce booleans, and they’re denoted by \#t and \#f. 

```
-7				  ; -7
3.14 				; 3.14

#t				  ; #t
(< 1 2)			; #t
(= 3 4)			; #f
```

## Arithmetic and Comparisons Primitives  
Primitives are built in functions that take exactly two arguments. They include all of the math and comparison operators. We also implemented the max function, which returns the larger of two numbers.

```
(+ 2 3)			; 5
(- 7 3)			; 4
(* 4 5)			; 20
(/ 9 3)			; 3
(max 8 1)		; 8
```

## Symbols and quote  
A symbol is a name such as x or hello. The define function takes in two parameters a symbol and an expression. The symbol is the name of the parameter and the expression is its value. To use a symbol as plain data, put quote in front of it or use the short hand ‘.

```
(define hello 2)			
(define x (+ hello 5))
hello				              ; 2 
'hello				            ; hello
x				                  ; 7
```

## Lists  
Lists are built in pairs. There are 4 list functions:   
cons:  add an item to front  
car: the first item  
cdr : everything after first  
null? : is the list empty

```
(cons 0 '(1 2))		; (0 1 2)
(car '(1 2 3))		; 1
(cdr '(1 2 3))		; (2 3)
(null? '())			  ; #t
```

## Conditionals  
(if expression body else) evaluates the test, then outputs the matching branch. Cond checks several tests and evaluates the first true branch. Use true in the last expression for the default case.

```
(if (> 5 3) 'yes 'no)		; yes
(if #f 1 2)				      ; 2

(define sign
  (lamda (n)
    (cond ((< n 0) -1)
	    ((= n 0) 0)
	    (#t 1))))

(sign -5)				; -1
(sign 0)				; 0
(sign 9)				; 1
```

## Lambda  
Using the lambda keyword defines a function. It takes in two parameters, a list of the parameters for the function you’re defining and the body of the function. Functions can call other functions, and functions can be passed to other functions and returned from them. 

```
(define square (lambda (n) (* n n)))
(square 7)						                ; 49
((lambda (a b) (+ a b)) 3 4)			    ; 7
```

# The Full EBNF Grammar  
A grammar defines the syntax rules of a language, and it is used to generate the lexer and parser for the language. Our grammar is as follows:

```
program = { datum } ;
datum   = NUMBER | SYMBOL | "#t" | "#f"
        | "(" { datum } ")"
        | "'" datum ;                (* NEW FROM STARTER: shorthand for (quote datum) *)
NUMBER  = [ "-" ] digit { digit } [ "." digit { digit } ] ;
SYMBOL  = one or more characters other than whitespace ( ) ' ; ;
COMMENT = ";" to end of line ;
```

Note that primitives such as max and any other special forms live in the evaluator because they are just lists. 

# AST Node Inventory

| Node | Fields | Produced by | Consumed by |
| :---- | :---- | :---- | :---- |
| NUMBER | number | Scanner and datum rule | Eval (self-evaulating), primitives |
| BOOLEAN | number (0/1) | \#t/\#f rules | is\_true |
| SYMBOL | name | SYMBOL\_LITERAL | lookup, us\_form |
| NIL | nane | empty items | list traversal |
| PAIR | car, cdr | items rule, cons | eval, print\_value |
| PRIMITIVE | name, function | global\_env | apply |
| CLOSURE | params, body, env | lambda | apply |

