# SEGUNDA PARTE - TRABALHO DE COMPILADORES

**Unidade Curricular:** Compiladores (DCC-FCUP)  
**Entrega:** `COMP_TP2.zip` (código-fonte) e `README.pdf`  
**Simulador MIPS:** [MARS](https://github.com/dpetersanderson/MARS)  

---

## DESCRIÇÃO DO PROJETO

Esta segunda parte do trabalho de Compiladores consiste na implementação de um gerador de código para o mesmo subconjunto de **Pascal** utilizado na primeira parte do trabalho.

O compilador foi estendido com três componentes principais:

- Tabela de símbolos;
- Geração de código intermédio em **Three-Address Code (TAC)**;
- Geração de código **MIPS** a partir do código TAC.

O objetivo é permitir que o código fonte Pascal seja analisado e posteriormente traduzido para código intermédio e código Assembly MIPS. O código MIPS gerado deve ser testado utilizando o simulador **MARS**.

---

## ARQUITETURA DO COMPILADOR

```text
CÓDIGO FONTE PASCAL
        ↓
[ ANÁLISE LÉXICA ] → Tokens
        ↓
[ ANÁLISE SINTÁTICA ] → AST
        ↓
[ TABELA DE SÍMBOLOS ] → Informação semântica
        ↓
[ GERAÇÃO DE CÓDIGO TAC ] → Código Intermédio
        ↓
[ GERAÇÃO DE CÓDIGO MIPS ] → Código Assembly
        ↓
[ MARS SIMULATOR ] → Execução
```

---

## COMPONENTES ADICIONADOS

### 1. TABELA DE SÍMBOLOS

Foi implementada uma tabela de símbolos responsável por armazenar a informação necessária durante o processo de compilação.

A tabela de símbolos permite associar cada identificador à respetiva informação semântica, nomeadamente o seu tipo e outras informações necessárias para a compilação.

#### Funcionalidades:

- Inserção de símbolos;
- Pesquisa de símbolos;
- Associação de identificadores aos respetivos tipos;
- Armazenamento de informação semântica necessária durante a compilação;
- Gestão da informação necessária para a geração de código.

A tabela de símbolos é utilizada como suporte às restantes fases do compilador.

---

### 2. CÓDIGO DE TRÊS ENDEREÇOS (TAC)

Foi implementado um gerador de código intermédio para a linguagem Pascal considerada no trabalho.

O gerador produz uma lista de instruções em **Three-Address Code**, permitindo representar as operações do programa de uma forma intermédia e independente do código MIPS final.

#### Funcionalidades:

- Geração de instruções TAC;
- Utilização de variáveis temporárias quando necessário;
- Representação de operações através de instruções de três endereços;
- Geração de código para as construções suportadas pelo subconjunto de Pascal;
- Impressão do código TAC gerado pelo compilador.

O código TAC gerado pode ser representado através de uma lista de instruções e posteriormente utilizado como entrada para o gerador de código MIPS.

---

### 3. GERADOR DE CÓDIGO MIPS

Foi implementado um gerador de código MIPS responsável por converter a lista de instruções de três endereços produzida anteriormente no respetivo código Assembly MIPS.

O gerador recebe as instruções TAC e produz num ficheiro o código MIPS correspondente.

#### Funcionalidades:

- Conversão de instruções TAC para MIPS;
- Geração de código Assembly;
- Escrita do código MIPS num ficheiro;
- Tradução das operações suportadas pelo compilador;
- Geração de código executável no simulador MARS.

O código MIPS gerado é testado utilizando o **MARS (MIPS Assembler and Runtime Simulator)**, conforme especificado no enunciado.

---

## CÓDIGO DE TRÊS ENDEREÇOS

O código intermédio utiliza instruções de três endereços para representar as operações do programa antes da sua conversão para MIPS.

De forma geral, as instruções podem representar operações como:

```text
x = y op z
```

bem como operações de controlo de fluxo através de labels e saltos.

O TAC funciona como uma representação intermédia entre a análise semântica do programa e a geração de código MIPS.

---

## GERAÇÃO DE CÓDIGO MIPS

O gerador MIPS recebe a lista de instruções TAC e converte cada instrução para o respetivo conjunto de instruções Assembly.

O resultado é escrito num ficheiro `.asm`, que pode posteriormente ser carregado no simulador MARS para testar a execução do programa.

```text
Código Pascal
      ↓
     TAC
      ↓
Código MIPS
      ↓
     MARS
      ↓
  Execução
```

---

## SAÍDAS GERADAS

O compilador gera o código intermédio e o código Assembly correspondente ao programa de entrada.

### Código TAC

O código TAC representa a forma intermédia do programa e pode ser utilizado para:

- Visualizar o resultado da geração de código intermédio;
- Facilitar a depuração;
- Servir de entrada para o gerador MIPS.

### Código MIPS

O código MIPS corresponde à tradução do código TAC para Assembly MIPS.

O ficheiro gerado pode ser carregado diretamente no **MARS** para testar a execução do programa.

---

## DEBUGGING

Durante o processo de compilação são disponibilizadas informações que permitem acompanhar as diferentes fases do compilador, nomeadamente:

1. Tokens reconhecidos pelo lexer;
2. Árvore sintática abstrata (AST);
3. Código intermédio TAC;
4. Código MIPS final.

Esta informação permite verificar o resultado de cada fase e facilita a identificação de possíveis erros durante a compilação.

---

