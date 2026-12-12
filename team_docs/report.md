# Report
## Design Story
We decided to extend the scheme intrepreter as we found scheme to be an interesting language from the limited exposure we had to it earlier in the semester. We wanted to dive deeper into the scheme language and understand it on a more intricate level which extending the scheme interpreter provided us with the opportunity to. We also found the lambda calculus to be interesting and so some of our sample programs (divide.scm and multiply.scm) were designed to display how our Scheme Interpreter can use lambda calculus to derive various concepts. Originally, we considered implementing dimensional analysis and unit conversion in our scheme interpreter but we decided against it due to implementation cost and a desire to highlight lambda calculus instead.
## Build Experience
Some features that came easily were adding primitives like max, adding shorthands like ', and adding special forms like cond. Once we established the general structure of the interpreter and understood the form of our langauge better, adding these small adjustments were not as intensive. However, the use of lambda calculus in some of our sample programs proved quite complex and difficult to implement due to the multitude of nested lambdas necessary. 
## Evaluation Summary
## Limitations
One limitation we ran into is that our scheme intepreter cannot represent strings. We chose to focus on numerical and symbolic operations and using lambda calculus. However, the implementation costs meant that strings were neglected to be implemented in our language properly.
## Individual Contribution Statements
### Alex
I completed part 3, adding a shorthand for quote, and part 4, adding a special form cond, of the Scheme Interpreter (Builder). I made the design scorecard (Coordinator) and updated the README with instructions for installation of the Interpreter and a walkthrough of how to run your first program (Scribe). I also wrote the multiply.scm sample program (Evaluator). The report was also created and partially wrote by me (Scribe).
### Michael
### Claire