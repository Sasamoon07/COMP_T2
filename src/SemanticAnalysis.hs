module SemanticAnalysis
    ( analyzeProgram
    , formatSymbolTable
    ) where

import qualified AST
import qualified Data.Map as Map
import Data.List (foldl', nub)
import qualified SymbolTable as ST

analyzeProgram :: AST.Program -> Either String ST.ScopeStack
analyzeProgram (AST.Program programName statements)
    | programName `elem` names =
        Left $ "Erro semântico: '" ++ programName ++ "' é o nome do programa e não pode ser usado como variável."
    | otherwise = do
        let withProgram =
                ST.declareSymbol programName
                    (ST.SymbolInfo ST.ProgramSym ST.VoidType False Nothing [])
                    ST.initialScope
            initial = foldl' (\scopes name -> ST.declareVariable name ST.UnknownType scopes) withProgram names
            inferred = inferTypes statements initial
        validateStatements inferred statements
        Right inferred
  where
    names = nub (concatMap variablesInStatement statements)

formatSymbolTable :: ST.ScopeStack -> String
formatSymbolTable scopes =
    unlines
        [ "  " ++ name ++ " : " ++ show (ST.dataType info)
            ++ " [" ++ show (ST.symbolCategory info) ++ "]"
        | scope <- reverse scopes
        , (name, info) <- Map.toList scope
        ]

variablesInStatement :: AST.Statement -> [String]
variablesInStatement (AST.Assignment name expr) = name : variablesInExpression expr
variablesInStatement (AST.If cond yes no) =
    variablesInExpression cond
        ++ concatMap variablesInStatement yes
        ++ maybe [] (concatMap variablesInStatement) no
variablesInStatement (AST.While cond body) =
    variablesInExpression cond ++ concatMap variablesInStatement body
variablesInStatement (AST.Write expr) = variablesInExpression expr
variablesInStatement (AST.WriteLn expr) = variablesInExpression expr
variablesInStatement (AST.Read name) = [name]
variablesInStatement (AST.ReadLn name) = [name]

variablesInExpression :: AST.Expression -> [String]
variablesInExpression (AST.Var name) = [name]
variablesInExpression (AST.IntLit _) = []
variablesInExpression (AST.StrLit _) = []
variablesInExpression (AST.BoolLit _) = []
variablesInExpression (AST.BinOp _ left right) =
    variablesInExpression left ++ variablesInExpression right
variablesInExpression (AST.UnOp _ expr) = variablesInExpression expr

inferTypes :: [AST.Statement] -> ST.ScopeStack -> ST.ScopeStack
inferTypes statements initial =
    let updated = foldl' inferStatement initial statements
    in if updated == initial then initial else inferTypes statements updated

inferStatement :: ST.ScopeStack -> AST.Statement -> ST.ScopeStack
inferStatement scopes (AST.Assignment name expr) =
    updateUnknownType name (inferExpressionType scopes expr) scopes
inferStatement scopes (AST.If _ yes no) =
    inferStatements (yes ++ maybe [] id no) scopes
inferStatement scopes (AST.While _ body) = inferStatements body scopes
inferStatement scopes (AST.Read name) = updateUnknownType name ST.IntegerType scopes
inferStatement scopes (AST.ReadLn name) = updateUnknownType name ST.IntegerType scopes
inferStatement scopes _ = scopes

inferStatements :: [AST.Statement] -> ST.ScopeStack -> ST.ScopeStack
inferStatements statements scopes = foldl' inferStatement scopes statements

inferExpressionType :: ST.ScopeStack -> AST.Expression -> ST.DataType
inferExpressionType scopes (AST.Var name) =
    maybe ST.UnknownType id (ST.getSymbolType name scopes)
inferExpressionType _ (AST.IntLit _) = ST.IntegerType
inferExpressionType _ (AST.StrLit _) = ST.StringType
inferExpressionType _ (AST.BoolLit _) = ST.BooleanType
inferExpressionType _ (AST.BinOp op _ _) =
    case op of
        AST.Add      -> ST.IntegerType
        AST.Sub      -> ST.IntegerType
        AST.Mul      -> ST.IntegerType
        AST.Div      -> ST.IntegerType
        AST.Equal    -> ST.BooleanType
        AST.NotEqual -> ST.BooleanType
        AST.Lt       -> ST.BooleanType
        AST.Gt       -> ST.BooleanType
        AST.Leq      -> ST.BooleanType
        AST.Geq      -> ST.BooleanType
        AST.And      -> ST.BooleanType
        AST.Or       -> ST.BooleanType
inferExpressionType _ (AST.UnOp AST.Neg _) = ST.IntegerType
inferExpressionType _ (AST.UnOp AST.Not _) = ST.BooleanType

updateUnknownType :: String -> ST.DataType -> ST.ScopeStack -> ST.ScopeStack
updateUnknownType _ _ [] = []
updateUnknownType name newType (scope:outer)
    | newType == ST.UnknownType = scope : outer
    | otherwise =
        case Map.lookup name scope of
            Just info
                | ST.dataType info == ST.UnknownType ->
                    Map.insert name (ST.makeVariable newType) scope : outer
            _ -> scope : outer

validateStatements :: ST.ScopeStack -> [AST.Statement] -> Either String ()
validateStatements scopes = mapM_ (validateStatement scopes)

validateStatement :: ST.ScopeStack -> AST.Statement -> Either String ()
validateStatement scopes (AST.Assignment name expr) = do
    targetType <- lookupType scopes name
    valueType <- validateExpression scopes expr
    requireCompatible ("atribuição a '" ++ name ++ "'") targetType valueType
validateStatement scopes (AST.If cond yes no) = do
    conditionType <- validateExpression scopes cond
    requireCompatible "condição do if" ST.BooleanType conditionType
    validateStatements scopes yes
    maybe (Right ()) (validateStatements scopes) no
validateStatement scopes (AST.While cond body) = do
    conditionType <- validateExpression scopes cond
    requireCompatible "condição do while" ST.BooleanType conditionType
    validateStatements scopes body
validateStatement scopes (AST.Write expr) = validateExpression scopes expr >> Right ()
validateStatement scopes (AST.WriteLn expr) = validateExpression scopes expr >> Right ()
validateStatement scopes (AST.Read name) = validateRead name
  where
    validateRead varName = lookupType scopes varName >>= requireCompatible ("read de '" ++ varName ++ "'") ST.IntegerType
validateStatement scopes (AST.ReadLn name) =
    lookupType scopes name >>= requireCompatible ("readln de '" ++ name ++ "'") ST.IntegerType

validateExpression :: ST.ScopeStack -> AST.Expression -> Either String ST.DataType
validateExpression scopes (AST.Var name) = lookupType scopes name
validateExpression _ (AST.IntLit _) = Right ST.IntegerType
validateExpression _ (AST.StrLit _) = Right ST.StringType
validateExpression _ (AST.BoolLit _) = Right ST.BooleanType
validateExpression scopes (AST.BinOp op left right) = do
    leftType <- validateExpression scopes left
    rightType <- validateExpression scopes right
    case op of
        AST.Add      -> integerOperation leftType rightType
        AST.Sub      -> integerOperation leftType rightType
        AST.Mul      -> integerOperation leftType rightType
        AST.Div      -> integerOperation leftType rightType
        AST.And      -> booleanOperation leftType rightType
        AST.Or       -> booleanOperation leftType rightType
        AST.Equal    -> comparison leftType rightType
        AST.NotEqual -> comparison leftType rightType
        AST.Lt       -> integerComparison leftType rightType
        AST.Gt       -> integerComparison leftType rightType
        AST.Leq      -> integerComparison leftType rightType
        AST.Geq      -> integerComparison leftType rightType
  where
    integerOperation leftType rightType = do
        requireCompatible "operador aritmético (operando esquerdo)" ST.IntegerType leftType
        requireCompatible "operador aritmético (operando direito)" ST.IntegerType rightType
        Right ST.IntegerType
    booleanOperation leftType rightType = do
        requireCompatible "operador lógico (operando esquerdo)" ST.BooleanType leftType
        requireCompatible "operador lógico (operando direito)" ST.BooleanType rightType
        Right ST.BooleanType
    comparison leftType rightType = do
        requireCompatible "operador de igualdade" leftType rightType
        Right ST.BooleanType
    integerComparison leftType rightType = do
        requireCompatible "comparação (operando esquerdo)" ST.IntegerType leftType
        requireCompatible "comparação (operando direito)" ST.IntegerType rightType
        Right ST.BooleanType
validateExpression scopes (AST.UnOp op expr) = do
    exprType <- validateExpression scopes expr
    case op of
        AST.Neg -> requireCompatible "negação aritmética" ST.IntegerType exprType >> Right ST.IntegerType
        AST.Not -> requireCompatible "negação lógica" ST.BooleanType exprType >> Right ST.BooleanType

lookupType :: ST.ScopeStack -> String -> Either String ST.DataType
lookupType scopes name =
    maybe
        (Left $ "Erro semântico: identificador '" ++ name ++ "' não declarado.")
        Right
        (ST.getSymbolType name scopes)

requireCompatible :: String -> ST.DataType -> ST.DataType -> Either String ()
requireCompatible context expected actual
    | expected == ST.UnknownType || actual == ST.UnknownType || expected == actual = Right ()
    | otherwise =
        Left $
            "Erro semântico: tipo incompatível em " ++ context
                ++ " (esperado " ++ show expected ++ ", obtido " ++ show actual ++ ")."
