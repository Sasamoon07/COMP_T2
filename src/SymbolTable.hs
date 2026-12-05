module SymbolTable where

import qualified Data.Map as Map

-- Categorias de símbolos em Pascal
data SymbolCategory
    = ProgramSym
    | Variable
    | Constant
    | Procedure
    | Function
    | Type
    deriving (Eq, Show)

-- Tipos de dados de Pascal (compatíveis com a tua AST: IntLit, BoolLit, etc.)
data DataType
    = IntegerType
    | RealType
    | BooleanType
    | CharType
    | StringType
    | ArrayType Int Int DataType        -- array [low..high] of tipo
    | RecordType [(String, DataType)]
    | VoidType                          -- retorno de procedures
    | UnknownType
    deriving (Eq, Show)

-- Informação semântica guardada para cada identificador
data SymbolInfo = SymbolInfo {
    symbolCategory :: SymbolCategory,
    dataType       :: DataType,
    isConstant     :: Bool,
    value          :: Maybe String,
    paramTypes     :: [DataType]        -- tipos dos parâmetros (para procedures/functions)
} deriving (Eq, Show)

type SymbolTable = Map.Map String SymbolInfo
type ScopeStack  = [SymbolTable]

-- Operações base sobre uma tabela de símbolos
emptyTable :: SymbolTable
emptyTable = Map.empty

insertSymbol :: String -> SymbolInfo -> SymbolTable -> SymbolTable
insertSymbol = Map.insert

lookupSymbol :: String -> SymbolTable -> Maybe SymbolInfo
lookupSymbol = Map.lookup

-- Gestão da pilha de escopos (âmbitos aninhados)
initialScope :: ScopeStack
initialScope = [emptyTable]

enterScope :: ScopeStack -> ScopeStack
enterScope stack = emptyTable : stack

exitScope :: ScopeStack -> ScopeStack
exitScope []       = error "Erro interno: pilha de âmbitos vazia."
exitScope (_:rest) = rest

-- Procura um identificador do âmbito mais interno para o global
lookupSymbolScope :: String -> ScopeStack -> Maybe SymbolInfo
lookupSymbolScope _ [] = Nothing
lookupSymbolScope name (current:outerScopes) =
    case lookupSymbol name current of
        Just info -> Just info
        Nothing   -> lookupSymbolScope name outerScopes

-- Verifica se já existe no âmbito atual (para detetar redeclarações)
isDeclaredInCurrentScope :: String -> ScopeStack -> Bool
isDeclaredInCurrentScope _ [] = False
isDeclaredInCurrentScope name (current:_) = Map.member name current

declareSymbol :: String -> SymbolInfo -> ScopeStack -> ScopeStack
declareSymbol _ _ [] = error "Erro interno: pilha de âmbitos vazia."
declareSymbol name info (current:outerScopes)
    | Map.member name current = error $ "Erro semântico: identificador '" ++ name ++ "' já declarado neste âmbito."
    | otherwise               = insertSymbol name info current : outerScopes

-- Construtores auxiliares para símbolos de Pascal
makeVariable :: DataType -> SymbolInfo
makeVariable typ = SymbolInfo Variable typ False Nothing []

makeConstant :: DataType -> String -> SymbolInfo
makeConstant typ val = SymbolInfo Constant typ True (Just val) []

makeProcedure :: [DataType] -> SymbolInfo
makeProcedure params = SymbolInfo Procedure VoidType False Nothing params

makeFunction :: [DataType] -> DataType -> SymbolInfo
makeFunction params retType = SymbolInfo Function retType False Nothing params

makeType :: DataType -> SymbolInfo
makeType typ = SymbolInfo Type typ False Nothing []

-- Funções de declaração na pilha de escopos
declareVariable :: String -> DataType -> ScopeStack -> ScopeStack
declareVariable name typ = declareSymbol name (makeVariable typ)

declareConstant :: String -> DataType -> String -> ScopeStack -> ScopeStack
declareConstant name typ val = declareSymbol name (makeConstant typ val)

declareProcedure :: String -> [DataType] -> ScopeStack -> ScopeStack
declareProcedure name params = declareSymbol name (makeProcedure params)

declareFunction :: String -> [DataType] -> DataType -> ScopeStack -> ScopeStack
declareFunction name params retType = declareSymbol name (makeFunction params retType)

declareType :: String -> DataType -> ScopeStack -> ScopeStack
declareType name typ = declareSymbol name (makeType typ)

-- Consultas de tipos
getSymbolType :: String -> ScopeStack -> Maybe DataType
getSymbolType name stack = dataType <$> lookupSymbolScope name stack

isInteger :: String -> ScopeStack -> Bool
isInteger name stack = getSymbolType name stack == Just IntegerType

isBoolean :: String -> ScopeStack -> Bool
isBoolean name stack = getSymbolType name stack == Just BooleanType