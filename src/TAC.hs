module TAC where

-- Operadores binários suportados no TAC (aritméticos, relacionais e lógicos de Pascal)
data TACBinOp
    = Add | Sub | Mul | Div | IntDiv | Mod
    | Eq  | Neq | Lt  | Le  | Gt     | Ge
    | And | Or
    deriving (Show, Eq)

-- Operadores unários suportados no TAC
data TACUnOp
    = Neg | Not
    deriving (Show, Eq)

-- Instruções do código de três endereços
data TAC
    = Assign String TACExpr                   -- x := expr
    | BinOp String TACBinOp TACExpr TACExpr   -- x := y op z
    | UnOp String TACUnOp TACExpr             -- x := op y
    | Label String                            -- L:
    | Goto String                             -- goto L
    | IfZ TACExpr String                      -- ifz cond goto L
    | IfNZ TACExpr String                     -- ifnz cond goto L
    | Param TACExpr                           -- param x
    | Call String Int                         -- call func, n
    | Return (Maybe TACExpr)                  -- return x (ou return vazio para procedures)
    deriving (Show, Eq)

-- Expressões / operandos no código de três endereços
data TACExpr
    = TACVar String         -- Variável do programa Pascal
    | TACInt Integer        -- Literal inteiro
    | TACReal Double        -- Literal real (Pascal: real)
    | TACChar Char          -- Literal caractere (Pascal: char)
    | TACStr String         -- Literal string
    | TACBool Bool          -- Literal booleano (true / false)
    | TACTemp Int           -- Variável temporária (t0, t1, ...)
    deriving (Show, Eq)

-- Programa como lista de instruções TAC
type TACProgram = [TAC]

-- Converte operador binário para string
showBinOp :: TACBinOp -> String
showBinOp Add    = "+"
showBinOp Sub    = "-"
showBinOp Mul    = "*"
showBinOp Div    = "/"
showBinOp IntDiv = "div"
showBinOp Mod    = "mod"
showBinOp Eq     = "="
showBinOp Neq    = "<>"
showBinOp Lt     = "<"
showBinOp Le     = "<="
showBinOp Gt     = ">"
showBinOp Ge     = ">="
showBinOp And    = "and"
showBinOp Or     = "or"

-- Converte operador unário para string
showUnOp :: TACUnOp -> String
showUnOp Neg = "-"
showUnOp Not = "not"

-- Converte instrução TAC para string (para debugging e visualização)
tacToString :: TAC -> String
tacToString (Assign dest expr)        = "  " ++ dest ++ " := " ++ showExpr expr
tacToString (BinOp dest op e1 e2)     = "  " ++ dest ++ " := " ++ showExpr e1 ++ " " ++ showBinOp op ++ " " ++ showExpr e2
tacToString (UnOp dest op e)          = "  " ++ dest ++ " := " ++ showUnOp op ++ " " ++ showExpr e
tacToString (Label lbl)               = lbl ++ ":"
tacToString (Goto lbl)                = "  goto " ++ lbl
tacToString (IfZ cond lbl)            = "  ifz " ++ showExpr cond ++ " goto " ++ lbl
tacToString (IfNZ cond lbl)           = "  ifnz " ++ showExpr cond ++ " goto " ++ lbl
tacToString (Param expr)              = "  param " ++ showExpr expr
tacToString (Call func n)             = "  call " ++ func ++ ", " ++ show n
tacToString (Return (Just expr))      = "  return " ++ showExpr expr
tacToString (Return Nothing)          = "  return"

-- Converte expressão TAC para string
showExpr :: TACExpr -> String
showExpr (TACVar v)   = v
showExpr (TACInt i)   = show i
showExpr (TACReal r)  = show r
showExpr (TACChar c)  = "'" ++ [c] ++ "'"
showExpr (TACStr s)   = "\"" ++ s ++ "\""
showExpr (TACBool b)  = if b then "true" else "false"
showExpr (TACTemp t)  = "t" ++ show t

-- Imprime o programa TAC completo de forma legível
printTAC :: TACProgram -> String
printTAC = unlines . map tacToString