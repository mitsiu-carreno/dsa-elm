---
theme:
  override:
    d2:
      theme: 200
---
<!-- jump_to_middle -->
Tuples, Pattern Matching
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
- Examplefy 4 non-Int values
<!-- pause -->
- - "1":String 
<!-- pause -->
- - '1':Char
<!-- pause -->
- - 1.2: Float 
<!-- pause -->
- - True: Bool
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

Recap
===
- In elm all functions must recibe a parameter/input (true/false)?
<!-- pause -->
True, all functions must have at least one parameter/input
<!-- pause -->
- In elm all functions must return value (output) (true/false)?
<!-- pause -->
True, all functions must reduce to a value

Recap
===
```elm
double : number -> number
double x = 
    x * 2
```
<!-- pause -->
- What's the name and type of the parameter / input?
<!-- pause -->
x : number
<!-- pause -->
- What's the expression and type returned (output) by addOne?
<!-- pause -->
x * 2 : number

Recap
===
- How do I define a function that adds one to a given number?
<!-- pause -->
```elm
addOne x =
    x + 1
```
<!-- pause -->
- How do I `type annotate` the function addOne?
<!-- pause -->
```elm {1}
addOne : number -> number
addOne x =
    x + 1
```
Recap
===
- Which command allows me to check if my code is valid elm code?
<!-- pause -->
```bash
# Windows                     
elm make src/<file>.elm       
                                                 
# Linux                       
elm make src/*
```

Recap
===
- Which command allows me to check if my code is correctly type annotated?
<!-- pause -->
```bash
elm-review
```
<!-- pause -->
- Which command allows me to check if my code passes a given set of tests? 
<!-- pause -->
```bash
elm-test
```

Recap
===
- Which command allows me to update my code to follow the format for elm code?
<!-- pause -->
```bash
elm-format src/
```
<!-- pause -->
- Which command is used to verify that the code follows the format for elm code?
<!-- pause -->
```bash
elm-format src/ --validate
```
<!-- end_slide -->
<!-- jump_to_middle -->
<!-- alignment: center -->
0. More Functions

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

Elm repl integration
===

Once our changes are saved:
```bash
elm repl

import Classwork

Classwork.double

Classwork.double 2
```


More functions
===
1. A new function "square" that takes a number and square's it (x^2)
```latex +render
\begin{align}
square\ 4 &\Longrightarrow 16 \\
square\ 3 &\Longrightarrow 9 \\
square\ 2 &\Longrightarrow 4 \\
square\ 1 &\Longrightarrow 1 \\
square\ (3+2) &\Longrightarrow square\ 5 \\
&\Longrightarrow 25 \\
\end{align}
``` 

More functions
===
2. A new function called "greet" so that it receives a String name and return "Hello " + name
```latex +render
\begin{align}
greet\ \text{``Daniel''} &\Longrightarrow \text{``Hola\ Daniel''} \\
\\
greet\ \text{``dANIEL''} &\Longrightarrow \text{``Hola\ dANIEL''} \\
\\
greet\ \text{``MARCO''} &\Longrightarrow \text{``Hola\ MARCO''} \\
\\
greet\ \text{``Fernanda''} &\Longrightarrow \text{``Hola\ Fernanda''} \\
\end{align}
``` 
More functions
===
3. A new function "buildMatricula" that takes the numerical portion of your matricula and returns it as a string starting with "UP" 
```latex +render
\begin{align}
buildMatricula\ 250001 &\Longrightarrow \text{``UP250001''} \\
buildMatricula\ 250002 &\Longrightarrow \text{``UP250002''} \\
buildMatricula\ 250003 &\Longrightarrow \text{``UP250003''} \\
\end{align}
```

\* You'll find handy the function     
`String.fromInt : Int -> String`
<!-- end_slide -->
<!-- jump_to_middle -->
<!-- alignment: center -->
1. Tuples

Data types
===
Previously we mentioned that elm supports the following data types:

```d2 +render +width:70%
vars: {
    d2-config: {
        layout-engine: elk
    }
}

classes: {
    invisible: {
        style.opacity: 0
        label: a
    }
}

grid-columns: 1
vertical-gap: 50

Primitives {
    grid-rows: 1
    label.near: top-center
    Bool
    Float
    Int
    ()
    Char
    List a
    String
}

Constrained {
    grid-rows: 1
    label.near: bottom-center

    pad-left-1.class: invisible
    pad-left-2.class: invisible

    number
    comparable
    appendable

    pad-right-1.class: invisible
    pad-right-2.class: invisible
}

Constrained.number -> Primitives.Float
Constrained.number -> Primitives.Int
Constrained.comparable -> Primitives.Float
Constrained.comparable -> Primitives.Int
Constrained.comparable -> Primitives.\()
Constrained.comparable -> Primitives.Char
Constrained.comparable -> Primitives.List a
Constrained.comparable -> Primitives.String
Constrained.appendable -> Primitives.String
```
Tuples
===
Tuples package **two or three expressions into a single expression**. The type of a tuple records the number of components and each of their types.

```elm
(1, "Hola") : (number, String)

(False, '@') : (Bool, Char)

("1", '1', 1.0) : (String, Char, Float)
```

Tuples
===
Tuples allow's us to send two or three expressions into a function:
```elm
add2 (x, y) = 
    x + y
```
What is add2 type annotation?
<!-- pause -->
```elm
add2 : (number, number) -> number
```

Tuples
===
What's this experssion type annotation?
<!-- column_layout: [1,1] -->
<!-- column: 0 -->
```elm
(1.0, "A")
```
```elm
('A', 3.12, False)
```
```elm
('A', "3.12", "")
```
<!-- column: 1 -->
<!-- pause -->
```elm
(Float, String)
```
<!-- pause -->
```elm
(Char, Float, Bool)
```
<!-- pause -->
```elm
(Char,String,String)
```

Tuples
===
Parenthesis matter! The type **(Char, Float, Bool)**
```elm
('A', 3.12, False)
```
Is different than **(Char,(Float,Bool))**
```elm
('A', (3.12, False))
```
These are different values!

Tuples
===
Let's write a function that build our matricula again:

```latex +render
\begin{align}
buildMatricula2\ (\text{``UP''}, 25, \text{``0001''}) &\Longrightarrow \text{``UP250001''} \\
buildMatricula2\ (\text{``UP''}, 25, \text{``0002''}) &\Longrightarrow \text{``UP250002''} \\
\end{align}
```

What's buildMatricula2 type annotation?
<!-- pause -->
```elm
buildMatricula2 : (String, Int, String) -> String
```
Let's make the function definition together

Tuples
===
```elm
buildMatricula2 : (String, Int, String) -> String
buildMatricula2 (uniId, generation, studId) =
    uniId 
    ++ (String.fromInt generation) 
    ++ studId
```

Tuples
===
Ok this implementation works but can you spot the **bug**?:
```elm
buildMatricula2 ("UP", 25, "00001")
```
<!-- pause -->
```elm
buildMatricula2 ("UP", 25, "00001")
"UP2500001"
```
Tuples
===
We used a tuple to create the function buildMatricula2, but we used a string for the studId can you create buildMatricula3 so that:

```latex +render
\begin{align}
buildMatricula2\ (\text{``UP''}, 25, 1) &\Longrightarrow \text{``UP250001''} \\
buildMatricula2\ (\text{``UP''}, 25, 2) &\Longrightarrow \text{``UP250002''} \\
\end{align}
```

Here's buildMatricula3 type annotation
```elm
buildMatricula3 : (String, Int, Int) -> String
```

Tuples
===
\* You'll find handy the function     
`String.padLeft : Int -> Char -> String -> String`

```latex +render
\begin{align}
String.padLeft\ 4 \text{`A'} \text{``''} &\Longrightarrow \text{``AAAA''} \\
\\
String.padLeft\ 4 \text{`@'} \text{``h''} &\Longrightarrow \text{``@@@h''} \\
\\
String.padLeft\ 4 \text{`!'} \text{``hola''} &\Longrightarrow \text{``hola''} \\
\end{align}
```
<!-- pause -->
```latex +render
\begin{align}
String.padLeft\ 4 \text{`0'} (String.fromInt\ 1) &\Longrightarrow String.padLeft\ 4 \text{`0'} \text{``1''} \\
&\Longrightarrow \text{``0001''}
\end{align}
```

<!-- end_slide -->
<!-- jump_to_middle -->
<!-- alignment: center -->
2. Polymorphic types

Anyone wants a token?
===
What is polymorphism?
<!-- pause -->
Probably your answer is related to Object Oriented Programming. But in this programming style (functional programming) is something else

Anyone wants a token?
===
```elm
mystery x = 
    x + 3
```
<!-- pause -->
Ok what is this a variable or a function?
<!-- pause -->
- A function
<!-- pause -->
What's it's type annotation?
<!-- pause -->
- mystery : number -> number
<!-- pause -->
How did we knew it's type annotation?
<!-- pause -->
- Addition (+) only is accepted on numbers

Anyone wants `10` tokens?
===
But what happens if we strip all hints on the possible operations on x?
```elm
mystery2 x = 
    x
```
What's it's type annotation?
<!-- pause -->
<!-- column_layout: [1,1] -->
<!-- column: 0 -->
```latex +render
\begin{align}
\text{mystery2 } : \alpha  -> \alpha \\
\end{align}
```
<!-- column: 1 -->
```elm
mystery2 : a -> a
mystery2 x = 
    x
```

Polymorphism
===
For all types **a**, mystery2 has type **a -> a**  
```elm
mystery2 : a -> a
mystery2 x = 
    x

mystery2 True       -- a instantiated to Bool
mystery2 2.5        -- a instantiated to Float
mystery2 "hola"     -- a instantiated to String
mystery2 'C'        -- a instantiated to Char
```

Polymorphism
===
What about the following expression:
```elm
mystery3 (x, y) = 
    y
```
Whats its type annotation?
<!-- pause -->
<!-- column_layout: [1,1] -->
<!-- column: 0 -->
```latex +render
\begin{align}
\text{mystery3 } : (\alpha, \beta)  -> \beta \\
\end{align}
```
<!-- column: 1 -->
```elm
mystery3 (a, b) -> b
mystery3 (x, y) = 
    y
```

Polymorphism
===
```elm
mystery3 (a, b) -> b
mystery3 (x, y) = 
    y
```
The first element of the tuple can be anything, but it shouldnt restrict the second:

```elm
mystery3 (True, 1.0)
mystery3 ("Ok", False)
mystery3 ('#', '2')
```

Polymorphism
===
We can impose restrictions on our parameters but that's an explicit decition
```elm
mystery4 (a, a) -> a
mystery4 (x, y) = 
    y
```

```elm
mystery4 (True, 1.0)    -- ❌
mystery4 ("Ok", False)  -- ❌
mystery4 ('#', '2')     -- ✅
```

<!-- end_slide -->
<!-- jump_to_middle -->
<!-- alignment: center -->
3. Pattern Matching

Patterns
===
A **pattern** is a way to describe the form of a value. A value can either match to a pattern, or not.

The goal is that patterns should be used to describe the values that you are interested in.

We already kinda used some patterns, when we expressed that a function receives a tuple
```elm
buildMatricula2 : (String, Int, String) -> String
buildMatricula2 (uniId, generation, studId) =
    uniId 
    ++ (String.fromInt generation) 
    ++ studId
```



Another usefull structure are case expressions:
<!-- column_layout: [1,1] -->
<!-- column: 0 -->
```latex +render
\begin{align}
\text{case } e1 &: \alpha \text{of} \\
pat1 &: \alpha \text{->} \\
& e2 : \beta
\\
pat2 &: \alpha \text{->} \\
& e3 : \beta
\end{align}
```
<!-- column: 1 -->
Notice that all possible values of type alpha must be evaluated consider:
```elm 
caseExample : Int -> Bool
caseExample num =
    case num of
        3 ->
            True
```
<!-- pause -->
```elm
        _ ->
            False
```

<!-- reset_layout -->
<!-- end_slide -->


