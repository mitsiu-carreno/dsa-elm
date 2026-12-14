module TestSuite exposing (..)

--import Expect exposing (Expectation)
--import Fuzz exposing (Fuzzer, int, list, string)
--import Classwork

import Test exposing (..)


suite : Test
suite =
    todo "Implement our first test. See https://package.elm-lang.org/packages/elm-explorations/test/latest for how to do this!"



{-
   # Generate based on ranges
   floatBetween : Float -> Float -> Fuzz.Fuzzer Float
   floatBetween min max =
       Fuzz.floatRange min max

   waitableAirplaneStatusFuzzer : Fuzz.Fuzzer Helper.AirplaneStatus
   waitableAirplaneStatusFuzzer =
       Fuzz.oneOf
           [ Fuzz.constant Helper.Delayed
           , Fuzz.constant Helper.OnTime
           ]

   # Generate a list of strings
           fuzz
               (list string)
               "isEmpty accept List string"
             <|
               \fuzzList ->
                   isEmpty fuzzList
                       |> Expect.equal (List.length fuzzList == 0)

   fuzz3 (floatRange -1.0e12 1.0e12) (floatRange -1.0e12 1.0e12) (floatRange -1.0e12 1.0e12)

   languageFuzzer :
       Fuzzer
           { name : String
           , releaseYear : Int
           , currentVersion : String
           }
   languageFuzzer =
       Fuzz.map3
           (\name releaseYear currentVersion ->
               { name = name
               , releaseYear = releaseYear
               , currentVersion = currentVersion
               }
           )
           Fuzz.string
           Fuzz.int
           Fuzz.string
-}
