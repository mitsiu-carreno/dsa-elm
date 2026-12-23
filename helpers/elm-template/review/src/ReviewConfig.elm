module ReviewConfig exposing (config)

{-| Do not rename the ReviewConfig module or the config function, because
`elm-review` will look for these.

To add packages that contain rules, add them to this review project using

    `elm install author/packagename`

when inside the directory containing this file.

-}

--import RequireFunctionSignature

import NoMissingTypeAnnotation
import NoMissingTypeAnnotationInLetIn
import NoUnused.Parameters
import NoUnused.Variables
import Review.Rule exposing (Rule)


config : List Rule
config =
    [ NoMissingTypeAnnotation.rule
    , NoMissingTypeAnnotationInLetIn.rule
    , NoUnused.Parameters.rule
    , NoUnused.Variables.rule

    {-
       , RequireFunctionSignature.rule
           "Classwork"
           "buildMatricula"
           "Int -> String"
    -}
    ]
