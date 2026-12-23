module TestSuite exposing (..)

import Classwork
import Expect
import Fuzz
import Test exposing (..)


squareTest : Test
squareTest =
    describe "Testing square function"
        [ fuzz Fuzz.int "Function square should accept int" <|
            \num ->
                Classwork.square num
                    |> Expect.equal (num ^ 2)
        , fuzz Fuzz.niceFloat "Function square should accept float" <|
            \num ->
                Classwork.square num
                    |> Expect.within (Expect.Absolute 0.000000001) (num ^ 2)
        ]


greetTest : Test
greetTest =
    describe "Testing greet function"
        [ fuzz Fuzz.string "Function greet should prepend any string with \"Hola \"" <|
            \str ->
                Classwork.greet str
                    |> Expect.equal ("Hola" ++ str)
        ]


buildMatricula : Test
buildMatricula =
    describe "Testing buildMatricula function"
        [ fuzz Fuzz.int "Function buildMatricula should prepend \"UP\" and the number " <|
            \num ->
                Classwork.buildMatricula num
                    |> Expect.equal ("UP" ++ String.fromInt num)
        ]
