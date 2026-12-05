# Segunda Parte — Trabalho de Compiladores

**Unidade Curricular:** Compiladores (DCC-FCUP)  
**Instituição:** DCC-FCUP  
**Entrega:** `COMP_TP2.zip` (código-fonte) e `README.pdf`  
**Simulador MIPS:** [MARS](https://github.com/dpetersanderson/MARS)

---

## Descrição do Projeto

Esta segunda parte do trabalho de Compiladores consiste na implementação de um gerador de código para o mesmo subconjunto de **Pascal** utilizado na primeira parte do trabalho.

O compilador foi estendido com três componentes principais:

- Tabela de símbolos;
- Geração de código intermédio em **Three-Address Code (TAC)**;
- Geração de código **MIPS** a partir do código TAC.

O objetivo é permitir que o código-fonte Pascal seja analisado e posteriormente traduzido para código intermédio e código Assembly MIPS. O código MIPS gerado deve ser testado utilizando o simulador **MARS**.

---

## Estrutura do Projeto

```text
COMP_TP2/
├── pascal-parser.cabal      # Configuração do projeto e dependências (Cabal)
├── README.md / README.pdf   # Documentação do trabalho
├── src/
│   ├── Main.hs              # Ponto de entrada e orquestração das fases
│   ├── Lexer.x              # Analisador léxico (Alex)
│   ├── Parser.y             # Analisador sintático (Happy)
│   ├── AST.hs               # Definição da Árvore Sintática Abstrata
│   ├── SymbolTable.hs       # Tabela de símbolos e gestão de escopos
│   ├── TAC.hs               # Estruturas de dados e impressão do TAC
│   ├── TACGenerator.hs      # Tradução da AST para instruções TAC
│   └── MIPSGenerator.hs     # Tradução de TAC para Assembly MIPS
└── test/
    └── ParserTests.hs       # Testes automatizados
```

---

## Arquitetura do Compilador

O processo de compilação segue as seguintes etapas:

```text
CÓDIGO-FONTE PASCAL
        |
        v
[ ANÁLISE LÉXICA ] ------> Tokens
        |
        v
[ ANÁLISE SINTÁTICA ] ---> AST
        |
        v
[ TABELA DE SÍMBOLOS ] --> Informação semântica
        |
        v
[ GERAÇÃO DE CÓDIGO TAC ] -> Código intermédio
        |
        v
[ GERAÇÃO DE CÓDIGO MIPS ] -> Código Assembly
        |
        v
[ SIMULADOR MARS ] -------> Execução
```

---

## Componentes Adicionados

### 1. Tabela de Símbolos (`SymbolTable.hs`)

Foi implementada uma tabela de símbolos responsável por armazenar a informação necessária durante o processo de compilação.

A tabela de símbolos permite associar cada identificador à respetiva informação semântica, nomeadamente o seu tipo, categoria (variável, constante, função, procedimento ou tipo) e escopo.

#### Funcionalidades

- Inserção de símbolos com deteção de redeclarações;
- Pesquisa de símbolos com resolução de escopos aninhados (`ScopeStack`);
- Associação de identificadores aos respetivos tipos (`integer`, `real`, `boolean`, `char`, `string`, `array`);
- Armazenamento de informação semântica necessária durante a compilação;
- Gestão da informação necessária para a geração de código.

### 2. Código de Três Endereços (`TAC.hs` e `TACGenerator.hs`)

Foi implementado um gerador de código intermédio para a linguagem Pascal considerada no trabalho.

O gerador produz uma lista de instruções em **Three-Address Code**, permitindo representar as operações do programa de uma forma intermédia e independente do código MIPS final.

#### Funcionalidades

- Geração de instruções TAC (`Assign`, `BinOp`, `UnOp`, `Label`, `Goto`, `IfZ`, `IfNZ`, `Param`, `Call`, `Return`);
- Utilização de variáveis temporárias (`t0`, `t1`, ...) e rótulos (`L0`, `L1`, ...) gerados automaticamente;
- Representação de operações aritméticas, relacionais e booleanas através de instruções de três endereços;
- Geração de código para as construções suportadas pelo subconjunto de Pascal (atribuições, `if-then-else`, `while-do`, `writeln`/`write`, `readln`/`read`);
- Impressão formatada do código TAC gerado pelo compilador no terminal.

### 3. Gerador de Código MIPS (`MIPSGenerator.hs`)

Foi implementado um gerador de código MIPS responsável por converter a lista de instruções de três endereços produzida anteriormente no respetivo código Assembly MIPS.

O gerador recebe as instruções TAC e produz num ficheiro o código MIPS correspondente.

#### Funcionalidades

- Conversão de instruções TAC para MIPS 32-bit;
- Mapeamento de variáveis do programa para registos preservados (`$s0`–`$s7`) e temporários (`$t0`–`$t7`);
- Geração automática das secções `.data` (literais *string* e *buffers* de leitura) e `.text` (`main:`);
- Tradução das operações suportadas pelo compilador e chamadas de sistema (`syscall` para escrita, leitura e terminação do programa);
- Escrita do código MIPS num ficheiro `.asm` executável no simulador MARS.

---

## Código de Três Endereços (TAC)

O código intermédio utiliza instruções de três endereços para representar as operações do programa antes da sua conversão para MIPS.

De forma geral, as instruções representam operações aritméticas, relacionais ou lógicas, por exemplo:

```text
t0 := x + y
```

O controlo do fluxo do programa é representado através de *labels* e saltos condicionais ou incondicionais (`ifz`, `ifnz`, `goto`).

O TAC funciona como uma representação intermédia entre a análise semântica do programa e a geração de código MIPS.

---

## Geração de Código MIPS

O gerador MIPS recebe a lista de instruções TAC e converte cada instrução para o respetivo conjunto de instruções Assembly.

O resultado é escrito num ficheiro `.asm`, que pode posteriormente ser carregado no simulador MARS para testar a execução do programa.

```text
Código Pascal
      |
      v
     TAC
      |
      v
Código MIPS
      |
      v
     MARS
      |
      v
  Execução
```

---

## Compilação e Execução

### Pré-requisitos

- **GHC** (Glasgow Haskell Compiler) e **Cabal**;
- Ferramentas **Alex** e **Happy** instaladas;
- **Java** (JRE/JDK) para executar o simulador [**MARS**](https://github.com/dpetersanderson/MARS).

### Compilar o Compilador

Na raiz do projeto (onde se encontra o ficheiro `pascal-parser.cabal`), executar:

```bash
cabal build
```

### Executar o Compilador

Para compilar um programa-fonte Pascal (`.pas`), executar:

```bash
cabal run pascal-parser -- exemplo.pas
```

### Testar o Código Gerado no MARS

1. Abrir o simulador MARS:
   ```bash
   java -jar Mars4_5.jar
   ```
2. Aceder a **File → Open...** e selecionar o ficheiro `.asm` gerado pelo compilador.
3. Premir **F3** (*Assemble*) para montar o código MIPS.
4. Premir **F5** (*Run*) para executar o programa e visualizar o resultado na consola de I/O do MARS.

---

## Saídas Geradas

O compilador gera o código intermédio e o código Assembly correspondente ao programa de entrada.

### Código TAC

O código TAC representa a forma intermédia do programa e é impresso no terminal durante a compilação, permitindo:

- Visualizar o resultado da geração de código intermédio;
- Facilitar a depuração;
- Servir de entrada para o gerador MIPS.

### Código MIPS

O código MIPS corresponde à tradução do código TAC para Assembly MIPS e é guardado num ficheiro `.asm` pronto a ser executado no **MARS**.

---

## Debugging

Durante o processo de compilação são disponibilizadas informações que permitem acompanhar as diferentes fases do compilador, nomeadamente:

1. Tokens reconhecidos pelo *lexer*;
2. Árvore Sintática Abstrata (AST);
3. Tabela de símbolos e validação semântica;
4. Código intermédio TAC;
5. Código MIPS final.

Esta informação permite verificar o resultado de cada fase e facilita a identificação de possíveis erros durante a compilação.
