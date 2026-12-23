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
Tuples package two or three expressions into a single expression. The type of a tuple records the number of components and each of their types.

