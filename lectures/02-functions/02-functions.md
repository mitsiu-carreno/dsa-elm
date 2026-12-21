---
theme:
  override:
    d2:
      theme: 200
---
<!-- jump_to_middle -->
Functions
===
<!-- column_layout: [1,1] -->
<!-- column: 0 -->
Mitsiu Alejandro Carreño Sarabia
<!-- column: 1 -->

Recap
===
- What is an expression?
<!-- pause -->
> Expressions: In mathematics, an expression is an arrangement of symbols (numbers, operators, variables, functions)

<!-- pause -->
- What is a value?
<!-- pause -->
> Value: The result of a calculation (a **final answer** that cannot be simplified further)      

Recap
===
- What does this simbol means?
```latex +render +width:10%
\[ \Longrightarrow \]
```
<!-- pause -->
`Reduces to` or `steps to`

<!-- pause -->
- Values are expressions?
<!-- pause -->
Yes
<!-- pause -->
- Expressions are values?
<!-- pause -->
Not always, then when?
<!-- pause -->

Recap
===
- Which primitive data types exists in elm?
<!-- pause -->
Bool, Int, Float, (), Char, List a, String
<!-- pause -->
- Examplefy 3 non-Int values
<!-- pause -->
- - "1":String 
<!-- pause -->
- - '1':Char
<!-- pause -->
- - 1.2: Float 
<!-- pause -->
<!-- new_line -->
- Which typing rules does the (+) operator has?
<!-- pause -->
e1 + e2 where e1 and e2 are number

Recap
===
- Which typing rules does the (++) operator has?
<!-- pause -->
e1 ++ e2 where e1 and e2 are appendable
<!-- pause -->
- What´s the meaning of the following syntax
```latex +render
\[ e : t \]
```
<!-- pause -->
An expression **e** has type **t**
<!-- pause -->
- What's elm treatment of ill-typed programs?
<!-- pause -->
Do not run

Homeworks
===
**1. Bring your computer on all session**       

Homeworks
===
**2. Install NodeJS**
https://nodejs.org/en/download
![](./assets/node-install.png)

Homeworks
===
**2.1 Install NodeJS**
https://nodejs.org/en/download
1. Accept terms
2. Choose a destination (Default is ok)
3. Custom setup (Default is Ok)
4. Automatically install the necesarry tools. `Not required`
5. Install

Verify your installation with these two commands:
```bash
node --version

npm --version
```

Homeworks
===

**2.2 Problems with powershell commands (Optional)**
```ps1
npm : File <PATH>
cannot be loaded because running scripts is disabled on this system.

CategoryInfo          : SecurityError
FullyQualifiedErrorId : UnauthorizedAccess
```
Open powershell with admin privileges, then close and reopen
```ps1
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned
```

Homeworks
===
**3. Install Elm**
https://guide.elm-lang.org/install/elm.html

1. Choose destination (Default is ok)
2. Choose components (Select all)
3. Start Menu folder (Default is ok)

```bash
#In a terminal (powershell) verify your installation with:
elm --version
```

**3.1 Elm tooling**
Run the command:
```bash
npm install -g elm-test elm-format elm-review
```

Homeworks
===
**3.2 Editor integration**
You can find a lot of elm integrations for your text editor at:
**https://github.com/elm/editor-plugins**

<!-- column_layout: [1,2] -->
<!-- column: 0 -->
This is VS-Code Plugin:
**https://marketplace.visualstudio.com/items?itemName=Elmtooling.elm-ls-vscode**
<!-- column: 1 -->
![](./assets/elm_tooling.png)

Homeworks
===
**3.2.1 VS-Code**
1. File -> Preferences -> Settings
2. Search settings: "@lang:elm"
3. Editor: Format On Save

Homeworks
===
**4. Understand your terminal path:**
- `cd <path>` Change to a specific directory
- `cd ..` Go to parent directory
- `pwd` Print current directory

**5. Basics of your code editor:**
- Know `filename` and `file path` of open file

Homeworks
===
**6. Master your keyword**
- How to keypress () [] {} - > < | \
- https://monkeytype.com/
- Practice PascalCase with shift key

**7. Upskill your english**


<!-- end_slide -->
<!-- jump_to_middle -->
<!-- alignment: center -->
1. Functions

Variables
===
We already saw that we can input expressions in the elm repl like:
```elm
> 5+2
7 : number

> (5*3)+15
30 : number
```

Variables
===
And briefly we saw a variable:
```elm
> (3*x)+5
-- NAMING ERROR ----------------------------------------------------------- REPL

I cannot find a `x` variable:

3|   (3*x)+5
        ^
```

How do I fix this error?

Variables
===
We must `bind a value` to the variable x:
```elm
> x = 4
4 : number
> (3*x)+5
17 : number
```

Elm says that x is of type number, which possible primitive data types can x be?
<!-- pause -->
- Float that happens to have no decimals
- Int

Variables
===
```elm
> x = 4
4 : number
```
Elm isn't completely sure if 4 is an Int or a Float with the given information it can be both!

Variables
===
Let's clarify which type the variable x is via a **type annotation**:
```latex +render
\[ e : t \]
```

```elm
> x : Int
> x = 4
> (3*x)+5
17 : Int
```

Functions
===
Previously we mentioned that:
> Expressions: In mathematics, an expression is an arrangement of symbols (numbers, operators, variables, functions)

But what is a function?

Functions 
===

In math we find:

<!-- column_layout: [1,1] -->
<!-- column: 0 -->
```latex +render +width:55%
\begin{align}
f(x) = 2 * x
\end{align}
```
<!-- pause -->
- f is the name of the function
- f(x) the function f has an input x 
- = 2 * x describe what the function does
<!-- pause -->
<!-- column: 1 -->
```d2 +render
direction: right
Domain{
}

Codomain {
}
Domain.2 -> Codomain.4 
Domain.1 -> Codomain.2
Domain.0 -> Codomain.0
Domain.-1 -> Codomain.-2
```

Functions
===
> Function from a set X to a set Y assigns to each element of X exactly one element of Y. The set X is called the domain of the function and the set Y is called the codomain of the function.


<!-- column_layout: [1,1] -->
<!-- column: 0 -->
```latex +render +width:55%
\begin{align}
f(x) = 2 * x
\end{align}
```
<!-- column: 1 -->
```d2 +render +width:75%
direction: right
Domain{
}

Codomain {
}
Domain.3 -> Codomain.6
Domain.2 -> Codomain.4 
Domain.1 -> Codomain.2
```

Functions
===
Let's dig deeper into our function definition:

```latex +render
\begin{align}
f(x) = 2 * x
\end{align}
```
<!-- column_layout: [1,2] -->
<!-- column: 0 -->
The typing rule for **\*** is:
<!-- column: 1 -->
```latex +render
\begin{align}
e1 * e2 &: number \\
if \\
e1 &: number \\
and \\
e2 &: number
\end{align}
```
<!-- reset_layout -->
What can be inferred about the input and output of our function f?

`Fun`ction definition
===
Let's start by our function type definition:
```elm
-- This is a comment
-- <FunctionName> : <InputType> -> <OutputType>
```
```latex +render
\begin{align}
f(x) = 2 * x
\end{align}
```
<!-- pause -->
```elm
f : number -> number
```
We defined a function **f** that receives a **number** and returns (->) a **number**

`Fun`ction definition
===
```latex +render
\begin{align}
f(x) = 2 * x
\end{align}
```
```elm
f : number -> number
```
Our type annotation describe:
- The function is called "f"
<!-- pause -->
- `Functions are expressions` and they have a type ":"
<!-- pause -->
- List of input types "number" separated by "->"
<!-- pause -->
- The final type is the function output type "number"

`Fun`ction definition
===
Once we type annotate our function we can define it's body (the transformations our function does to the inputs)

```latex +render
\begin{align}
f(x) = 2 * x
\end{align}
```
```elm
f : number -> number
f x = 
    2 * x
```

`Fun`ction definition
===
In the functional paradigm `all functions must receive an input and return an expression` 
```elm +line_numbers {2}
-- The function f receives a number and produces a number
f : number -> number
f x = 
    2 * x
```

`Fun`ction definition
===
What do you think about the following code:
```elm
f : number -> string
f x =
  2 * x
```

Ill-typed expressions
===
```elm
f : number -> string
f x =
  2 * x
-- TYPE MISMATCH ----------------------------- REPL

Something is off with the body of the `f` definition:

4|   2*x
     ^^^
The body is:
    number

But the type annotation on `f` says it should be:
    string
```

`Fun`ction application
===
To use the functions we just defined, we have to `apply` it. 
1. We specify the function to apply by it's name
2. We have to provide a value for the input "x"
<!-- column_layout: [2,1] -->
<!-- column: 0 -->
```elm +line_numbers
-- Function definition
f : number -> number
f x = 
    2 * x

-- Function application
f 4
```
<!-- column: 1 -->
So we would have that 
```latex +render
\[ f\ 4 \Longrightarrow  8 \]
```

`Fun`ction application
===
<!-- column_layout: [2,1] -->
<!-- column: 0 -->
```elm +line_numbers
-- Function definition
f : number -> number
f x = 
    2 * x

-- Function application
f 4
f 3
f 2
f 1
f (3+2)
```
<!-- column: 1 -->
<!-- pause -->
So we would have that 
```latex +render
\begin{align}
f\ 4 &\Longrightarrow 8 \\
f\ 3 &\Longrightarrow 6 \\
f\ 2 &\Longrightarrow 4 \\
f\ 1 &\Longrightarrow 2 \\
f\ (3+2) &\Longrightarrow f\ 5 \\
&\Longrightarrow 10 \\
\end{align}
``` 

`Fun`ction application
===
What about:
<!-- column_layout: [2,1] -->
<!-- column: 0 -->
```elm +line_numbers
-- Function definition
f : number -> number
f x = 
    2 * x

-- Function application
f (f 2)

f (f (3+2))
```
<!-- column: 1 -->
<!-- pause -->
We would have that:
```latex +render
\begin{align}
f\ (f\ 2) &\Longrightarrow f\ 4 \\
&\Longrightarrow 8 \\
\end{align}
``` 

```latex +render
\begin{align}
f\ (f\ (3+2)) &\Longrightarrow f\ (f\ 5) \\
&\Longrightarrow f\ 10 \\
&\Longrightarrow 20 \\
\end{align}
``` 

Ill-typed expressions
===
```elm
f : number -> number
f x = 
    2 * x

f "Hola"
-- TYPE MISMATCH ----------- REPL
The 1st argument to `f` is not what I expect:

6|   f "Hola"
       ^^^^^^
This argument is a string of type:
    String
But `f` needs the 1st argument to be:
    number
Hint: Try using String.toInt to convert it to an integer?
```

Lab
===

```d2 +render
hw: Did you make your homework?
hw.shape : diamond

rip : Go to 192\.168\.8\.XXX\n\nUser\: <your ip>\nPass: <your choice>
hw -> rip : no

cd: open your terminal in the repo\ncd <path/to/repo>/lectures/02-functions/lab/
hw -> cd : yes
rip -> cd
``` 
Lab - Destination: our lab
===
**Method 1 - VS code**
- Open the folder `<path/to/repo>/lectures/` in vs code

![](./assets/vs-folder.png)

Lab - Destination: our lab
===
**Method 1 - VS code**

- Open a new terminal

![](./assets/vs-term-1.png)

Lab - Destination: our lab
===
**Method 1 - VS code**
- Choose between Powershell or cmd

![](./assets/vs-term-2.png)

Lab - Destination: our lab
===
**Method 2 - File explorer and Powershell**
- Secondary click "Abrir en terminal"

![](./assets/open-ps-1.png)

Lab - Destination: our lab
===
**Method 2 - File explorer and Powershell**
![](./assets/open-ps-2.png)

Lab - Destination: our lab
===
**Method 3 - File explorer and cmd**
- Click path bar

![](./assets/open-cmd-1.png)

Lab - Destination: our lab
===
**Method 3 - File explorer and cmd**
- Erase current path and write "cmd"

![](./assets/open-cmd-2.png)

Lab - Destination: our lab
===
**Method 3 - File explorer and cmd**
![](./assets/open-cmd-3.png)

Lab - Destination: our lab
===
**Method 4 - If you didn't complete your homework**

<!-- column_layout: [1,2] -->
<!-- column: 0 -->
Open your browser and type 192.168.8.XXX

<!-- column: 1 -->
![](./assets/lab-login.png)

Lab - Destination: our lab
===
**Method 4 - If you didn't complete your homework**

<!-- column_layout: [1,2] -->
<!-- column: 0 -->
Once logged-in you'll see:
<!-- column: 1 -->
![](./assets/lab-landing.png)

Lab - Destination: our lab
===
**Method 4 - If you didn't complete your homework**

<!-- column_layout: [1,2] -->
<!-- column: 0 -->
You can change the theme:
<!-- column: 1 -->
![](./assets/lab-theme.png)

Lab - Destination: our lab
===
**Method 4 - If you didn't complete your homework**

<!-- column_layout: [1,2] -->
<!-- column: 0 -->
On the left panel navigate to the lecture and lab folder, then click on terminal:
<!-- column: 1 -->
![](./assets/lab-browse.png)

Lab - Destination: our lab
===
**Method 4 - If you didn't complete your homework**

You can validate your path with `pwd` and `ls` commands:

![](./assets/lab-ls-command.png)

Lab - Elm project Anatomy
===
Let's list the files on our current directory:
```bash
ls
# Or traverse your filesystem with:
cd 02-functions/lab # Move inside the directories
cd .. # Go to patern directory
```
- `src` folder to write our code
- `elm.json` is the file describing all libraries required for our project to run.
- `test` folder with unit testing
- `review` folder with code quality assurance rules 

 

Lab - Destination: our lab
===

Finally on the left panel click **src** and **Classwork.elm**      
Let's open the file **src/Classwork.elm** and write our double function:
![](./assets/lab-edit.png)


Lab - Destination: our lab
===
```elm
-- src/Classwork.elm content:
module Classwork exposing (..)


double : number -> number
double x =
    x * 2
```
Elm repl integration
===

Once our changes are saved:
```bash
elm repl

import Classwork

Classwork.double

Classwork.double 2
```

Lab - Professional code - `Valid code`
===
Let's begin by making sure our code is valid elm code
```bash
# Windows
elm make src/<file>.elm

# Linux
elm make src/* 



# Expected output
Success! Compiled 1 module.
```

Lab - Professional code - `Type annotations`
===
You are required to add all type annotations on variables and functions
<!-- column_layout: [2,1] -->
<!-- column: 0 -->
```elm {5}
-- src/Classwork.elm content:
module Classwork exposing (..)


double : number -> number
double x =
    2 * x

```
<!-- column: 1 -->
```bash
elm-review

# Expected output
I found no errors!
```

Lab - Professional code - `Type annotations`
===
Failing to add the type annotation looks gives this error:
```bash
elm-review
-- ELM-REVIEW ERROR ---------- src/Classwork.elm:4:1

NoMissingTypeAnnotation: Missing type annotation for `double`

4| double x =
   ^^^^^^
5|     2 * x

Type annotations help you understand what happens in the code, and it will help the compiler give better error messages.

I found 1 error in 1 file.
```

Lab - Professional code - `Behavioral correctness`
===
I asked for a function named **double** that given any number, produces the number multiplied by two.

Does the following code satisfies?
```elm
-- src/Classwork.elm content:
double : number -> number
double x =
    x - 1
```

Lab - Professional code - `Behavioral correctness`
===
Test enable to check that the function produces the required behavior.    
We'll check our code against a set of tests given to you.
```bash
elm-test
...
✗ Function double should accept int

Given 0
    -1
    ╷
    │ Expect.equal
    ╵
    0
```

Lab - Professional code - `Behavioral correctness`
===
<!-- column_layout: [1,1] -->
<!-- column: 0 -->
```elm
-- src/Classwork.elm content:
double : number -> number
double x =
    x - 1
```
```bash
elm-test
Given 0
    -1
    ╷
    │ Expect.equal
    ╵
    0
```
<!-- column: 1 -->
The test try to apply **double** with the value 0:
```latex +render
\begin{align}
double\ 0 &\Longrightarrow 0 - 1 \\
&\Longrightarrow -1 \\
\end{align}
``` 

Instead the test expected:
```latex +render
\begin{align}
double\ 0 &\Longrightarrow 0 * 2 \\
&\Longrightarrow 0 \\
\end{align}
``` 

Lab - Professional code - `Behavioral correctness`
===
Let's fix our code:
```elm
-- src/Classwork.elm content:
double : number -> number
double x =
    x * 2
```

Lab - Professional code - `Behavioral correctness`
===
With the correct code when we run our tests:

```bash
elm-test
Compiling > Starting tests
Running 2 tests. To reproduce these results, run: elm-test --fuzz 100 --seed 140581675811086


TEST RUN PASSED

Duration: 85 ms
Passed:   2
Failed:   0
```

Lab - Professional code - `Formatter`
===
Finally having correct code is not enough, we are going to enforce a specific writing code style:

```bash
elm-format src/ 
This will overwrite the following files to use Elm's preferred style:
    src/Classwork.elm
This cannot be undone! Make sure to back up these files before proceeding.

Are you sure you want to overwrite these files with formatted versions? (y/n)

y
Processing file src/Classwork.elm
```

Lab - Professional code - `Formatter`
===
Let's analyse the changes elm-test applied to **src/Classwork.elm**
```diff
 module Classwork exposing (..)
-double     : number -> number
-double x     =   x*2
+
+
+double : number -> number
+double x =
+    x * 2
```

Remember git diff?

Lab - Professional code - `Formatter`
===
If we all write using the same style, it's easier to read eachothers code.

<!-- column_layout: [3,2] -->
<!-- column: 0 -->
![](./assets/hard-read.png)
<!-- column: 1 -->
![](./assets/easy-read.png)

Lab - Professional code - `Formatter`
===
There are two commands, one to modify our code to apply a standarized format:
```bash
elm-format src/ 
```
The second is to verify if the code applied the standarized format:
```bash
elm-format src/ --validate
```

Homeworks
===
**1. Bring your computer on all session**       

Homeworks
===
**2. Install NodeJS**
https://nodejs.org/en/download
![](./assets/node-install.png)

Homeworks
===
**2.1 Install NodeJS**
https://nodejs.org/en/download
1. Accept terms
2. Choose a destination (Default is ok)
3. Custom setup (Default is Ok)
4. Automatically install the necesarry tools. `Not required`
5. Install

Verify your installation with these two commands:
```bash
node --version

npm --version
```

Homeworks
===

**2.2 Problems with powershell commands (Optional)**
```ps1
npm : File <PATH>
cannot be loaded because running scripts is disabled on this system.

CategoryInfo          : SecurityError
FullyQualifiedErrorId : UnauthorizedAccess
```
Open powershell with admin privileges, then close and reopen
```ps1
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned
```

Homeworks
===
**3. Install Elm**
https://guide.elm-lang.org/install/elm.html

1. Choose destination (Default is ok)
2. Choose components (Select all)
3. Start Menu folder (Default is ok)

```bash
#In a terminal (powershell) verify your installation with:
elm --version
```

**3.1 Elm tooling**
Run the command:
```bash
npm install -g elm-test elm-format elm-review
```

Homeworks
===
**3.2 Editor integration**
You can find a lot of elm integrations for your text editor at:
**https://github.com/elm/editor-plugins**

<!-- column_layout: [1,2] -->
<!-- column: 0 -->
This is VS-Code Plugin:
**https://marketplace.visualstudio.com/items?itemName=Elmtooling.elm-ls-vscode**
<!-- column: 1 -->
![](./assets/elm_tooling.png)

Homeworks
===
**3.2.1 VS-Code**
1. File -> Preferences -> Settings
2. Search settings: "@lang:elm"
3. Editor: Format On Save

Homeworks
===
**4. Understand your terminal path:**
- `cd <path>` Change to a specific directory
- `cd ..` Go to parent directory
- `pwd` Print current directory

**5. Basics of your code editor:**
- Know `filename` and `file path` of open file

Homeworks
===
**6. Master your keyword**
- How to keypress () [] {} - > < | \
- https://monkeytype.com/
- Practice PascalCase with shift key

**7. Upskill your english**

