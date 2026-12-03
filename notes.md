# Notes from Direction C:

## Part 1:

1. Trace (+ 1 (* 2 3)) through eval. Which case handles the outer list, in what order are its parts evaluated, and what does apply receive?\
The parser builds the list (+ 1 (* 2 3)) out of cons cells and give it to eval. Since ( is part of a PAIR, evan gets past the first switch and checks if it is a special token. The first item is +, which is not a special token, so the outer list is treated as a call and handled by the the last line of eval. The line looks up + to get the primitive and uses eval_list to evaluate from left to right. 1 is a number and evaluates to itself. (* 2 3) is another call, and * gets looked up, 2 and 3 evaluate to themselves, and then get multiplied into 6. The outer call is evaluated on 1 and 6 which results in 7, which gets printed. 
2. Why is if a special form in eval, when + is a primitive? What would go wrong with (if (= n 0) 1 (fact (- n 1))) if if were a primitive?\
A primitive only is able to see values that have already been computed. If if were a primitve, (if (= n 0) 1 (fact(- n 1))) would evaluate all three operations before if ran, including (fact(- n 1)) even when n is 0. Then fact would be called with -1, and so on. The recursion would never end and would crash the program. 
3. In functions.scm, add3 is called after adder has already returned. How does lookup still find a? Name the two scopes on the chain.\
The interpreter can point to the scope that a was created in, and the scope will stay alive as long as it is still pointed to. (adder 3) makes the scope, and (add3 4) makes a new scope, whose parent is the first scope. b is found in the second scope, and the interpreter looks to the first scope to find a.  

## Part 4:
1. Each change touched a different file. How did you decide where each one belonged?\
We decided where each change belonged based on which stage of the interpreter was responsible for the relevant behavior. For example, the max primitive was added in scheme.c because primitives are implemented and executed in the evaluator. The quote shorthand changes were made in scanner.l and parser.y because it is a syntax shortcut that must be recognized by the lexer and translated during parsing. cond was added to schme.c because it was a special form that needed to be handled directly by the evaluator. 
2. ' needed no change to eval. What does that tell you about the difference between syntax and meaning?\
Syntax is how a program is written but the actual meaning is what it does. Both syntax forms 'x and (quote x) evaluate the exact same way and have the same meaning but they are written differently syntactically. 