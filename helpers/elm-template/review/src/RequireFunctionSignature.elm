module RequireFunctionSignature exposing (rule)

import Elm.Syntax.Declaration as Declaration exposing (Declaration)
import Elm.Syntax.Module as Module
import Elm.Syntax.Node as Node exposing (Node)
import Elm.Syntax.TypeAnnotation as TypeAnnotation exposing (TypeAnnotation)
import Review.Rule as Rule exposing (Error, Rule)


rule : String -> String -> String -> Rule
rule moduleName functionName expectedSignature =
    Rule.newModuleRuleSchema
        ("RequireFunctionSignature." ++ moduleName ++ "." ++ functionName)
        False
        |> Rule.withModuleDefinitionVisitor
            (\node _ ->
                ( []
                , String.join "." (Module.moduleName (Node.value node))
                    == moduleName
                )
            )
        |> Rule.withDeclarationEnterVisitor
            (declarationVisitor functionName expectedSignature)
        |> Rule.fromModuleRuleSchema


declarationVisitor :
    String
    -> String
    -> Node Declaration
    -> Bool
    -> ( List (Error {}), Bool )
declarationVisitor functionName expectedSignature node isTargetModule =
    if not isTargetModule then
        ( [], isTargetModule )

    else
        case Node.value node of
            Declaration.FunctionDeclaration function ->
                let
                    name =
                        Node.value (Node.value function.declaration).name
                in
                if name == functionName then
                    case function.signature of
                        Nothing ->
                            ( [ signatureError
                                    functionName
                                    expectedSignature
                                    "Missing type annotation"
                                    node
                              ]
                            , isTargetModule
                            )

                        Just signature ->
                            let
                                actualSignature =
                                    typeToString
                                        (Node.value signature).typeAnnotation
                            in
                            if actualSignature == expectedSignature then
                                ( [], isTargetModule )

                            else
                                ( [ signatureError
                                        functionName
                                        expectedSignature
                                        actualSignature
                                        signature
                                  ]
                                , isTargetModule
                                )

                else
                    ( [], isTargetModule )

            _ ->
                ( [], isTargetModule )


typeToString : Node TypeAnnotation -> String
typeToString annotation =
    case Node.value annotation of
        TypeAnnotation.GenericType name ->
            name

        TypeAnnotation.Typed name arguments ->
            let
                ( moduleName, typeName ) =
                    Node.value name
            in
            String.join " "
                (String.join "." (moduleName ++ [ typeName ])
                    :: List.map typeArgumentToString arguments
                )

        TypeAnnotation.FunctionTypeAnnotation input output ->
            functionInputToString input
                ++ " -> "
                ++ typeToString output

        TypeAnnotation.Tupled types ->
            "("
                ++ String.join ", " (List.map typeToString types)
                ++ ")"

        TypeAnnotation.Unit ->
            "()"

        _ ->
            "<unsupported type>"


functionInputToString : Node TypeAnnotation -> String
functionInputToString annotation =
    case Node.value annotation of
        TypeAnnotation.FunctionTypeAnnotation _ _ ->
            "(" ++ typeToString annotation ++ ")"

        _ ->
            typeToString annotation


typeArgumentToString : Node TypeAnnotation -> String
typeArgumentToString annotation =
    case Node.value annotation of
        TypeAnnotation.FunctionTypeAnnotation _ _ ->
            "(" ++ typeToString annotation ++ ")"

        TypeAnnotation.Typed _ (_ :: _) ->
            "(" ++ typeToString annotation ++ ")"

        _ ->
            typeToString annotation


signatureError : String -> String -> String -> Node a -> Error {}
signatureError functionName expectedSignature actualSignature node =
    Rule.error
        { message = "Incorrect type annotation for " ++ functionName
        , details =
            [ "Expected:"
            , functionName ++ " : " ++ expectedSignature
            , "Found:"
            , actualSignature
            ]
        }
        (Node.range node)
