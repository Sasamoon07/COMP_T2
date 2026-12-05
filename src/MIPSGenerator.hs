module MIPSGenerator (generateMIPS) where

import TAC
import qualified Data.Map as Map
import Data.List (nub)
import Data.Char (ord)

-- =======================================
-- COLETA DE STRINGS DO TAC
-- =======================================

collectStrings :: TACProgram -> [String]
collectStrings = foldr collect []
  where
    collect (Assign _ e) acc = collectExpr e acc
    collect (BinOp _ _ left right) acc = collectExpr left (collectExpr right acc)
    collect (UnOp _ _ expr) acc = collectExpr expr acc
    collect (IfZ e _) acc    = collectExpr e acc
    collect (IfNZ e _) acc   = collectExpr e acc
    collect (Param e) acc    = collectExpr e acc
    collect (Return (Just e)) acc = collectExpr e acc
    collect _ acc            = acc

collectExpr :: TACExpr -> [String] -> [String]
collectExpr (TACStr s) acc = s : acc
collectExpr _ acc          = acc

-- =======================================
-- GERADOR PRINCIPAL
-- =======================================

generateMIPS :: TACProgram -> String
generateMIPS instrs =
    let strings  = nub (collectStrings instrs)
        numbered = zip strings [0..]
        strMap   = Map.fromList [ (s, "str_" ++ show n) | (s, n) <- numbered ]
        variables = nub (concatMap collectVariables instrs)
        variableMap = Map.fromList
            [ (name, "var_" ++ show n) | (name, n) <- zip variables [0 :: Int ..] ]
        spilledTemps = nub (filter (>= 8) (concatMap collectTempIds instrs))
        tempMap = Map.fromList [(n, "temp_" ++ show n) | n <- spilledTemps]
    in unlines $
        [ "# ===== SEÇÃO DE DADOS ====="
        , ".data"
        , "  input:     .space 100"
        , "  newline:   .asciiz \"\\n\""
        , "  true_str:  .asciiz \"true\""
        , "  false_str: .asciiz \"false\""
        ]
        ++ map declareString (Map.toList strMap)
        ++ map declareVariable (Map.toList variableMap)
        ++ map declareTemporary (Map.toList tempMap)
        ++ [ ""
           , "# ===== SEÇÃO DE CÓDIGO ====="
           , ".text"
           , ".globl main"
           , "main:"
           ]
        ++ concatMap (instrToMIPS strMap variableMap tempMap) instrs
        ++ [ ""
           , "# ===== FINALIZAÇÃO ====="
           , "  li $v0, 10"
           , "  syscall"
           ]

declareString :: (String, String) -> String
declareString (value, label) =
    "  " ++ label ++ ": .asciiz " ++ show value

declareVariable :: (String, String) -> String
declareVariable (_, label) = "  " ++ label ++ ": .word 0"

declareTemporary :: (Int, String) -> String
declareTemporary (_, label) = "  " ++ label ++ ": .word 0"

collectTempIds :: TAC -> [Int]
collectTempIds (Assign _ expr) = tempIdsInExpr expr
collectTempIds (BinOp dest _ left right) =
    tempIdFromName dest ++ tempIdsInExpr left ++ tempIdsInExpr right
collectTempIds (UnOp dest _ expr) = tempIdFromName dest ++ tempIdsInExpr expr
collectTempIds (IfZ expr _) = tempIdsInExpr expr
collectTempIds (IfNZ expr _) = tempIdsInExpr expr
collectTempIds (Param expr) = tempIdsInExpr expr
collectTempIds (Return (Just expr)) = tempIdsInExpr expr
collectTempIds _ = []

tempIdsInExpr :: TACExpr -> [Int]
tempIdsInExpr (TACTemp n) = [n]
tempIdsInExpr _ = []

tempIdFromName :: String -> [Int]
tempIdFromName ('t':digits) =
    case reads digits of
        [(number, "")] -> [number]
        _ -> []
tempIdFromName _ = []

collectVariables :: TAC -> [String]
collectVariables (Assign name expr) = sourceName name ++ variablesInExpr expr
collectVariables (BinOp dest _ left right) =
    destinationVariable dest ++ variablesInExpr left ++ variablesInExpr right
collectVariables (UnOp dest _ expr) = destinationVariable dest ++ variablesInExpr expr
collectVariables (IfZ expr _) = variablesInExpr expr
collectVariables (IfNZ expr _) = variablesInExpr expr
collectVariables (Param expr) = variablesInExpr expr
collectVariables (Return (Just expr)) = variablesInExpr expr
collectVariables _ = []

variablesInExpr :: TACExpr -> [String]
variablesInExpr (TACVar name) = sourceName name
variablesInExpr _ = []

sourceName :: String -> [String]
sourceName ('$':_) = []
sourceName name = [name]

destinationVariable :: String -> [String]
destinationVariable name
    | null (tempIdFromName name) = sourceName name
    | otherwise = []

-- =======================================
-- GERAÇÃO DE CÓDIGO PARA TAC
-- =======================================

instrToMIPS :: Map.Map String String -> Map.Map String String -> Map.Map Int String -> TAC -> [String]
instrToMIPS _ _ _ (Label lbl) = [lbl ++ ":"]

instrToMIPS _ _ _ (Goto lbl) = ["  j " ++ lbl]

instrToMIPS strings variables temporaries (IfZ expr lbl) =
    let (reg, code) = exprToMIPS strings variables temporaries expr
    in lines code ++ ["  beqz " ++ reg ++ ", " ++ lbl]

instrToMIPS strings variables temporaries (IfNZ expr lbl) =
    let (reg, code) = exprToMIPS strings variables temporaries expr
    in lines code ++ ["  bnez " ++ reg ++ ", " ++ lbl]

instrToMIPS strings variables temporaries (Assign var expr) =
    let (reg, code) = exprToMIPS strings variables temporaries expr
        store = case var of
            ('$':_) -> ["  move " ++ var ++ ", " ++ reg]
            _ -> ["  sw " ++ reg ++ ", " ++ (variables Map.! var)]
    in lines code ++ store

instrToMIPS strings variables temporaries (BinOp dest op left right) =
    let (leftReg, leftCode) = loadExpr strings variables temporaries "$t8" left
        (rightReg, rightCode) = loadExpr strings variables temporaries "$t9" right
        (target, storeResult) = tempDestination variables temporaries dest
    in leftCode ++ rightCode ++ binaryOperation target op leftReg rightReg ++ storeResult

instrToMIPS strings variables temporaries (UnOp dest op expr) =
    let (sourceReg, code) = loadExpr strings variables temporaries "$t8" expr
        (target, storeResult) = tempDestination variables temporaries dest
        operation = case op of
            Neg -> ["  sub " ++ target ++ ", $zero, " ++ sourceReg]
            Not -> ["  seq " ++ target ++ ", " ++ sourceReg ++ ", $zero"]
    in code ++ operation ++ storeResult

-- Passagem de parâmetros para escrita (Pascal: write / writeln)
instrToMIPS strings variables temporaries (Param expr@(TACStr _)) =
    let (reg, code) = exprToMIPS strings variables temporaries expr
    in lines code ++
       [ "  move $a0, " ++ reg
       , "  li $v0, 4"          -- syscall 4: imprimir string
       , "  syscall"
       ]

instrToMIPS strings variables temporaries (Param expr@(TACReal _)) =
    let (reg, code) = exprToMIPS strings variables temporaries expr
    in lines code ++
       [ "  mov.s $f12, " ++ reg
       , "  li $v0, 2"
       , "  syscall"
       ]

instrToMIPS strings variables temporaries (Param expr@(TACChar _)) =
    let (reg, code) = exprToMIPS strings variables temporaries expr
    in lines code ++
       [ "  move $a0, " ++ reg
       , "  li $v0, 11"
       , "  syscall"
       ]

instrToMIPS strings variables temporaries (Param expr) =
    let (reg, code) = exprToMIPS strings variables temporaries expr
    in lines code ++
       [ "  move $a0, " ++ reg
       , "  li $v0, 1"          -- syscall 1: imprimir inteiro
       , "  syscall"
       ]

instrToMIPS strings variables temporaries (Return (Just expr)) =
    let (reg, code) = exprToMIPS strings variables temporaries expr
    in lines code ++ ["  move $v0, " ++ reg, "  jr $ra"]

instrToMIPS _ _ _ (Return Nothing) = ["  jr $ra"]

-- Chamadas de I/O de Pascal (writeln, write, readln, read)
instrToMIPS _ _ _ (Call "writeln" _) =
    [ "  la $a0, newline"
    , "  li $v0, 4"
    , "  syscall"
    ]

instrToMIPS _ _ _ (Call "write" _) = []

instrToMIPS _ _ _ (Call "readln" _) =
    [ "  li $v0, 5"              -- syscall 5: ler inteiro do teclado
    , "  syscall"
    , "  move $t0, $v0"
    ]

instrToMIPS _ _ _ (Call "read" _) =
    [ "  li $v0, 5"
    , "  syscall"
    , "  move $t0, $v0"
    ]

instrToMIPS _ _ _ (Call "readln_str" _) =
    [ "  li $v0, 8"              -- syscall 8: ler string
    , "  la $a0, input"
    , "  li $a1, 100"
    , "  syscall"
    ]

-- Chamadas a funções/procedimentos definidos pelo utilizador em Pascal
instrToMIPS _ _ _ (Call funcName _) =
    [ "  jal " ++ funcName ]

binaryOperation :: String -> TACBinOp -> String -> String -> [String]
binaryOperation target op left right =
    case op of
        Add  -> [ "  add " ++ target ++ ", " ++ left ++ ", " ++ right ]
        Sub  -> [ "  sub " ++ target ++ ", " ++ left ++ ", " ++ right ]
        Mul  -> [ "  mul " ++ target ++ ", " ++ left ++ ", " ++ right ]
        Div  -> [ "  div " ++ left ++ ", " ++ right, "  mflo " ++ target ]
        IntDiv -> [ "  div " ++ left ++ ", " ++ right, "  mflo " ++ target ]
        Mod  -> [ "  div " ++ left ++ ", " ++ right, "  mfhi " ++ target ]
        Eq   -> [ "  seq " ++ target ++ ", " ++ left ++ ", " ++ right ]
        Neq  -> [ "  sne " ++ target ++ ", " ++ left ++ ", " ++ right ]
        Lt   -> [ "  slt " ++ target ++ ", " ++ left ++ ", " ++ right ]
        Le   -> [ "  sle " ++ target ++ ", " ++ left ++ ", " ++ right ]
        Gt   -> [ "  sgt " ++ target ++ ", " ++ left ++ ", " ++ right ]
        Ge   -> [ "  sge " ++ target ++ ", " ++ left ++ ", " ++ right ]
        And  -> [ "  and " ++ target ++ ", " ++ left ++ ", " ++ right ]
        Or   -> [ "  or " ++ target ++ ", " ++ left ++ ", " ++ right ]

tempDestination :: Map.Map String String -> Map.Map Int String -> String -> (String, [String])
tempDestination variables temporaries name =
    case tempIdFromName name of
        [number]
            | number < 8 -> ("$t" ++ show number, [])
            | otherwise -> ("$t8", ["  sw $t8, " ++ (temporaries Map.! number)])
        _ ->
            case Map.lookup name variables of
                Just label -> ("$t8", ["  sw $t8, " ++ label])
                Nothing -> invalidTempName name

invalidTempName :: String -> a
invalidTempName name = error $ "Destino TAC inválido para temporário: " ++ name

loadExpr :: Map.Map String String -> Map.Map String String -> Map.Map Int String -> String -> TACExpr -> (String, [String])
loadExpr _ _ _ scratch (TACVar ('$':name)) =
    let source = '$' : name
    in (scratch, ["  move " ++ scratch ++ ", " ++ source])
loadExpr _ variables _ scratch (TACVar name) =
    (scratch, ["  lw " ++ scratch ++ ", " ++ (variables Map.! name)])
loadExpr _ _ temporaries scratch (TACTemp n)
    | n < 8 =
        let source = "$t" ++ show n
        in (scratch, ["  move " ++ scratch ++ ", " ++ source])
    | otherwise = (scratch, ["  lw " ++ scratch ++ ", " ++ (temporaries Map.! n)])
loadExpr _ _ _ scratch (TACInt n) =
    (scratch, ["  li " ++ scratch ++ ", " ++ show n])
loadExpr _ _ _ scratch (TACBool value) =
    (scratch, ["  li " ++ scratch ++ ", " ++ if value then "1" else "0"])
loadExpr _ _ _ scratch (TACChar value) =
    (scratch, ["  li " ++ scratch ++ ", " ++ show (ord value)])
loadExpr strings _ _ scratch (TACStr value) =
    (scratch, ["  la " ++ scratch ++ ", " ++ (strings Map.! value)])
loadExpr _ _ _ _ (TACReal value) =
    ("$f0", ["  li.s $f0, " ++ show value])

-- =======================================
-- EXPRESSÕES
-- =======================================

exprToMIPS :: Map.Map String String -> Map.Map String String -> Map.Map Int String -> TACExpr -> (String, String)

exprToMIPS _ _ _ (TACVar ('$':name)) = ('$' : name, "")

exprToMIPS _ variables _ (TACVar name) =
    ("$t8", "  lw $t8, " ++ (variables Map.! name) ++ "\n")

exprToMIPS _ _ temporaries (TACTemp n)
    | n < 8 = ("$t" ++ show n, "")
    | otherwise = ("$t8", "  lw $t8, " ++ (temporaries Map.! n) ++ "\n")

exprToMIPS _ _ _ (TACInt n) =
    ("$t8", "  li $t8, " ++ show n ++ "\n")

exprToMIPS strings _ _ (TACStr s) =
    let label = strings Map.! s
    in ("$t8", "  la $t8, " ++ label ++ "\n")

exprToMIPS _ _ _ (TACReal n) =
    ("$f0", "  li.s $f0, " ++ show n ++ "\n")

exprToMIPS _ _ _ (TACChar c) =
    ("$t8", "  li $t8, " ++ show (ord c) ++ "\n")

exprToMIPS _ _ _ (TACBool True) =
    ("$t8", "  li $t8, 1\n")

exprToMIPS _ _ _ (TACBool False) =
    ("$t8", "  li $t8, 0\n")
