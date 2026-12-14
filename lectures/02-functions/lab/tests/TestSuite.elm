module TestSuite exposing (..)

import Expect
import Fuzz
import Classwork
import Test exposing (..)

doubleTest : Test
doubleTest =
    describe "Testing double function"
        [ fuzz Fuzz.int "Function double should accept int" <|
            \num ->
                Classwork.double num
                    |> Expect.equal (num * 2)
        , fuzz Fuzz.niceFloat "Function double should accept float" <|
            \num ->
                Classwork.double num
                    |> Expect.within (Expect.Absolute 0.000000001) (num * 2)
        ]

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


