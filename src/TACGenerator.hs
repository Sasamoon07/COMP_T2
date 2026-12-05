module TACGenerator (generateTAC) where

import qualified AST
import TAC
import Control.Monad.State

-- Estado do gerador: (próximo temporário, próximo rótulo, lista de instruções)
type GenState = (Int, Int, [TAC])
type GenM = State GenState

-- Gera um novo temporário único (retorna como TACTemp)
freshTemp :: GenM TACExpr
freshTemp = do
    (tempCount, labelCount, instrs) <- get
    put (tempCount + 1, labelCount, instrs)
    return (TACTemp tempCount)

-- Gera um novo rótulo único
freshLabel :: GenM String
freshLabel = do
    (tempCount, labelCount, instrs) <- get
    put (tempCount, labelCount + 1, instrs)
    return $ "L" ++ show labelCount

-- Adiciona uma instrução à lista
emit :: TAC -> GenM ()
emit instr = do
    (tempCount, labelCount, instrs) <- get
    put (tempCount, labelCount, instrs ++ [instr])

-- Helper: converte um TACTemp ou TACVar no seu nome String
tempName :: TACExpr -> String
tempName (TACTemp n) = "t" ++ show n
tempName (TACVar v)  = v
tempName _           = error "tempName: esperado TACTemp ou TACVar"

-- Função principal: converte AST para TAC
generateTAC :: AST.Program -> TACProgram
generateTAC (AST.Program _name stmts) =
    let initialState = (0, 0, []) :: GenState
        (_, (_, _, instrs)) = runState (genStmts stmts) initialState
    in instrs

-- Gera código para lista de statements
genStmts :: [AST.Statement] -> GenM ()
genStmts = mapM_ genStmt

-- Gera código para um statement individual de Pascal
genStmt :: AST.Statement -> GenM ()
genStmt (AST.Assignment var expr) = do
    tacExpr <- genExpr expr
    emit $ Assign var tacExpr

genStmt (AST.If cond thenStmts elseStmts) = do
    elseLabel <- freshLabel
    endLabel  <- freshLabel
    condTemp  <- genExpr cond
    emit $ IfZ condTemp elseLabel
    genStmts thenStmts
    emit $ Goto endLabel
    emit $ Label elseLabel
    case elseStmts of
        Just stmts -> genStmts stmts
        Nothing    -> return ()
    emit $ Label endLabel

genStmt (AST.While cond bodyStmts) = do
    startLabel <- freshLabel
    endLabel   <- freshLabel
    emit $ Label startLabel
    condTemp <- genExpr cond
    emit $ IfZ condTemp endLabel
    genStmts bodyStmts
    emit $ Goto startLabel
    emit $ Label endLabel

genStmt (AST.Write expr) = do
    tacExpr <- genExpr expr
    emit $ Param tacExpr
    emit $ TAC.Call "write" 1

genStmt (AST.WriteLn expr) = do
    tacExpr <- genExpr expr
    emit $ Param tacExpr
    emit $ TAC.Call "writeln" 1

genStmt (AST.Read var) = do
    emit $ TAC.Call "read" 0
    emit $ Assign var (TACVar "$t0")

genStmt (AST.ReadLn var) = do
    emit $ TAC.Call "readln" 0
    emit $ Assign var (TACVar "$t0")

-- Gera código para expressões de Pascal
genExpr :: AST.Expression -> GenM TACExpr
genExpr (AST.Var v)      = return $ TACVar v
genExpr (AST.IntLit i)   = return $ TACInt i
genExpr (AST.StrLit s)   = return $ TACStr s
genExpr (AST.BoolLit b)  = return $ TACBool b

genExpr (AST.BinOp op left right) = do
    leftTemp   <- genExpr left
    rightTemp  <- genExpr right
    resultTemp <- freshTemp
    let tacOp = mapBinOp op
    emit $ TAC.BinOp (tempName resultTemp) tacOp leftTemp rightTemp
    return resultTemp

genExpr (AST.UnOp op expr) = do
    exprTemp   <- genExpr expr
    resultTemp <- freshTemp
    let tacOp = mapUnOp op
    emit $ TAC.UnOp (tempName resultTemp) tacOp exprTemp
    return resultTemp

-- Mapeia operadores binários da AST para operadores do TAC
mapBinOp :: AST.Op -> TACBinOp
mapBinOp AST.Add    = TAC.Add
mapBinOp AST.Sub    = TAC.Sub
mapBinOp AST.Mul    = TAC.Mul
mapBinOp AST.Div    = TAC.Div
mapBinOp AST.Equal  = TAC.Eq
mapBinOp AST.NotEqual = TAC.Neq
mapBinOp AST.Lt     = TAC.Lt
mapBinOp AST.Leq    = TAC.Le
mapBinOp AST.Gt     = TAC.Gt
mapBinOp AST.Geq    = TAC.Ge
mapBinOp AST.And    = TAC.And
mapBinOp AST.Or     = TAC.Or

-- Mapeia operadores unários da AST para operadores do TAC
mapUnOp :: AST.UnaryOp -> TACUnOp
mapUnOp AST.Neg = TAC.Neg
mapUnOp AST.Not = TAC.Not