module Main where

import AST (Expression(..), Op(..), Program(..), Statement(..))
import Control.Monad (unless)
import Data.List (isInfixOf)
import Lexer (Token(..), alexScanTokens)
import MIPSGenerator (generateMIPS)
import Parser (parse)
import qualified SymbolTable as ST
import SemanticAnalysis (analyzeProgram)
import qualified TAC as TAC
import TACGenerator (generateTAC)

assertEqual :: (Eq a, Show a) => String -> a -> a -> IO ()
assertEqual name expected actual =
    unless (expected == actual) $
        fail (name ++ "\nEsperado: " ++ show expected ++ "\nObtido: " ++ show actual)

main :: IO ()
main = do
    let tokens = alexScanTokens "program P; begin x := 2 + 3 * 4 end."
        expectedTokens =
            [ TokenProgram, TokenId "P", TokenSemicolon, TokenBegin
            , TokenId "x", TokenAssign, TokenInt 2, TokenPlus
            , TokenInt 3, TokenTimes, TokenInt 4, TokenEnd, TokenDot
            ]
        expectedAst =
            Program "P"
                [ Assignment "x"
                    (BinOp Add (IntLit 2) (BinOp Mul (IntLit 3) (IntLit 4)))
                ]

    assertEqual "Análise léxica" expectedTokens tokens
    assertEqual "Análise sintática e precedência" expectedAst (parse tokens)

    let pipelineAst =
            parse . alexScanTokens $
                "program G; begin x := 2 + 3 * 4; write(\"ok\"); writeln(x); readln(x) end."
    case analyzeProgram pipelineAst of
        Left err -> fail ("Análise semântica inesperadamente falhou: " ++ err)
        Right scopes ->
            assertEqual "Tipo inferido para x" (Just ST.IntegerType) (ST.getSymbolType "x" scopes)

    let tac = generateTAC pipelineAst
        assembly = generateMIPS tac
    assertEqual "Geração TAC não vazia" True (not (null tac))
    assertEqual "MIPS contém multiplicação" True ("mul " `isInfixOf` assembly)
    assertEqual "MIPS contém adição" True ("add " `isInfixOf` assembly)
    assertEqual "Operandos imediatos usam registos distintos" True
        ("  li $t8, 3\n  li $t9, 4\n  mul $t0, $t8, $t9" `isInfixOf` assembly)
    assertEqual "Variáveis têm armazenamento próprio" True
        ("var_0: .word 0" `isInfixOf` assembly && "  sw " `isInfixOf` assembly && "  lw " `isInfixOf` assembly)
    assertEqual "MIPS contém string" True (".asciiz \"ok\"" `isInfixOf` assembly)
    assertEqual "MIPS contém syscall de string" True ("li $v0, 4" `isInfixOf` assembly)
    assertEqual "MIPS contém leitura" True ("li $v0, 5" `isInfixOf` assembly)

    let spillAssembly =
            generateMIPS
                [ TAC.BinOp "t8" TAC.Add (TAC.TACInt 5) (TAC.TACInt 6)
                , TAC.Assign "result" (TAC.TACTemp 8)
                ]
    assertEqual "Temporários além dos registos disponíveis são preservados" True
        ("temp_8: .word 0" `isInfixOf` spillAssembly
            && "  sw $t8, temp_8" `isInfixOf` spillAssembly
            && "  lw $t8, temp_8" `isInfixOf` spillAssembly)

    let invalidAst = parse . alexScanTokens $ "program Bad; begin x := true + 1 end."
    case analyzeProgram invalidAst of
        Left _ -> pure ()
        Right _ -> fail "A análise semântica devia rejeitar a soma de booleano e inteiro."

    putStrLn "Todos os testes passaram."
