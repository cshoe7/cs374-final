# cs374-final: Direction C: Extend the Scheme Interpreter
## Claire Shoemaker, Alex Hickman, and Michael Cummins
### What
We extended an Interpreter for the Scheme language. Scheme is what’s known as a Functional Language, which is a programming language made up of individual, composable functions rather than the imperative, line by line structure that characterizes most modern languages. Each variable, conditional and structure can be expressed using nested function calls.
### Installation
First, ensure that you have installed git and have a terminal then clone this repository with  
```
git clone https://github.com/cshoe7/cs374-final.git
```
and move into the repository with  
```
cd cs374-final
```
Next, try running one of the sample programs with
```
cat programs/basics.scm | ./scheme
``` 
Expected Output
```
7
9
(a b c)
2
inf
-0
3
```
### Run your First Program in 30 Seconds
You can run your own Scheme program as well! 
#### Step 1 Create a Scheme File
Create a file named test.scm.  
#### Step 2 Write your First Program
Add the following code:
```
(+ 2 3)
(define x 5)
(= x 5)
```
#### Step 3 Run the Program
Execute the command in your terminal
``` 
make && cat programs/test.scm | ./scheme
```
Expected Output  
```
5
#t
```
Congratulations! You have successfully run your first Scheme program.  
For more detailed information about the language and interpreter implementation, see our [language reference](team_docs/language_reference.md)