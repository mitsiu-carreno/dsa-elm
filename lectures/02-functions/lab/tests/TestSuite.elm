module TestSuite exposing (..)

import Classwork
import Expect
import Fuzz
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
