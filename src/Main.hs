module Main where

import AST (Program(..))
import Lexer (alexScanTokens)
import MIPSGenerator (generateMIPS)
import Parser (parse)
import SemanticAnalysis (analyzeProgram, formatSymbolTable)
import System.Environment (getArgs)
import System.FilePath (replaceExtension)
import TAC (printTAC)
import TACGenerator (generateTAC)

main :: IO ()
main = do
    args <- getArgs
    (inputPath, outputPath, content) <- case args of
        path : output : _ -> do
            source <- readFile path
            pure (Just path, output, source)
        [path] -> do
            source <- readFile path
            pure (Just path, replaceExtension path ".asm", source)
        [] -> do
            putStrLn "A ler do stdin (termina com Ctrl+D)..."
            source <- getContents
            pure (Nothing, "output.asm", source)

    putStrLn "=== COMPILADOR DE PASCAL ==="
    maybe (pure ()) (\path -> putStrLn ("Ficheiro: " ++ path)) inputPath
    putStrLn "\nCÓDIGO FONTE:"
    putStrLn content

    let tokens = alexScanTokens content
    putStrLn "TOKENS:"
    print tokens

    let ast = parse tokens
    putStrLn "\nÁRVORE SINTÁTICA ABSTRATA:"
    print (ast :: Program)

    scopes <- either (ioError . userError) pure (analyzeProgram ast)
    putStrLn "\nTABELA DE SÍMBOLOS:"
    putStr (formatSymbolTable scopes)

    let tac = generateTAC ast
    putStrLn "\nCÓDIGO TAC:"
    putStr (printTAC tac)

    let assembly = generateMIPS tac
    writeFile outputPath assembly
    putStrLn ("\nCÓDIGO MIPS guardado em: " ++ outputPath)
