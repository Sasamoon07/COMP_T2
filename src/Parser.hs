{-# OPTIONS_GHC -w #-}
module Parser where

import AST
import Lexer
import qualified Data.Array as Happy_Data_Array
import qualified Data.Bits as Bits
import Control.Applicative(Applicative(..))
import Control.Monad (ap)

-- parser produced by Happy Version 1.20.1.1

data HappyAbsSyn t4 t5 t6 t7 t8
	= HappyTerminal (Token)
	| HappyErrorToken Prelude.Int
	| HappyAbsSyn4 t4
	| HappyAbsSyn5 t5
	| HappyAbsSyn6 t6
	| HappyAbsSyn7 t7
	| HappyAbsSyn8 t8

happyExpList :: Happy_Data_Array.Array Prelude.Int Prelude.Int
happyExpList = Happy_Data_Array.listArray (0,218) ([256,0,0,16,0,0,0,2,0,0,0,0,0,512,32,0,0,57416,3,16384,0,0,0,0,512,49152,8417,8,7168,33294,0,0,2048,0,0,128,0,0,8,0,32768,0,0,1,0,3612,130,0,32,0,0,2,0,57792,2080,0,3612,130,14336,65024,7,7168,33294,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3612,130,49152,8417,8,784,32736,32768,15876,0,0,0,1024,0,0,0,0,0,40960,15876,0,0,3612,130,49152,8417,8,7168,33294,0,57792,2080,0,3612,130,49152,8417,8,7168,33294,0,57792,2080,0,3612,130,49152,8417,8,7168,33294,0,57792,2080,0,57347,383,0,0,0,0,0,40960,15876,0,0,57347,383,12288,65024,23,0,0,1,0,4096,0,57347,127,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,32768,15876,0,0,0,0,0,61440,0,0,3840,0,0,240,0,0,0,0,0,0,0,3072,0,0,192,0,0,15,0,61440,0,0,3840,0,16,2046,0,57344,127,0,0,0,57418,3,16384,0,0,0,0,0,0,0,0,0
	])

{-# NOINLINE happyExpListPerState #-}
happyExpListPerState st =
    token_strs_expected
  where token_strs = ["error","%dummy","%start_parse","Program","StatementList","Body","Statement","Expression","program","begin","end","if","then","else","while","do","and","or","not","true","false","write","writeln","read","readln","id","int","string","':='","'<>'","'<='","'>='","'+'","'-'","'*'","'/'","'='","'<'","'>'","'('","')'","';'","'.'","%eof"]
        bit_start = st Prelude.* 44
        bit_end = (st Prelude.+ 1) Prelude.* 44
        read_bit = readArrayBit happyExpList
        bits = Prelude.map read_bit [bit_start..bit_end Prelude.- 1]
        bits_indexed = Prelude.zip bits [0..43]
        token_strs_expected = Prelude.concatMap f bits_indexed
        f (Prelude.False, _) = []
        f (Prelude.True, nr) = [token_strs Prelude.!! nr]

action_0 (9) = happyShift action_2
action_0 (4) = happyGoto action_3
action_0 _ = happyFail (happyExpListPerState 0)

action_1 (9) = happyShift action_2
action_1 _ = happyFail (happyExpListPerState 1)

action_2 (26) = happyShift action_4
action_2 _ = happyFail (happyExpListPerState 2)

action_3 (44) = happyAccept
action_3 _ = happyFail (happyExpListPerState 3)

action_4 (42) = happyShift action_5
action_4 _ = happyFail (happyExpListPerState 4)

action_5 (10) = happyShift action_6
action_5 _ = happyFail (happyExpListPerState 5)

action_6 (12) = happyShift action_9
action_6 (15) = happyShift action_10
action_6 (22) = happyShift action_11
action_6 (23) = happyShift action_12
action_6 (24) = happyShift action_13
action_6 (25) = happyShift action_14
action_6 (26) = happyShift action_15
action_6 (5) = happyGoto action_7
action_6 (7) = happyGoto action_8
action_6 _ = happyFail (happyExpListPerState 6)

action_7 (11) = happyShift action_32
action_7 _ = happyFail (happyExpListPerState 7)

action_8 (42) = happyShift action_31
action_8 _ = happyReduce_2

action_9 (19) = happyShift action_22
action_9 (20) = happyShift action_23
action_9 (21) = happyShift action_24
action_9 (26) = happyShift action_25
action_9 (27) = happyShift action_26
action_9 (28) = happyShift action_27
action_9 (34) = happyShift action_28
action_9 (40) = happyShift action_29
action_9 (8) = happyGoto action_30
action_9 _ = happyFail (happyExpListPerState 9)

action_10 (19) = happyShift action_22
action_10 (20) = happyShift action_23
action_10 (21) = happyShift action_24
action_10 (26) = happyShift action_25
action_10 (27) = happyShift action_26
action_10 (28) = happyShift action_27
action_10 (34) = happyShift action_28
action_10 (40) = happyShift action_29
action_10 (8) = happyGoto action_21
action_10 _ = happyFail (happyExpListPerState 10)

action_11 (40) = happyShift action_20
action_11 _ = happyFail (happyExpListPerState 11)

action_12 (40) = happyShift action_19
action_12 _ = happyFail (happyExpListPerState 12)

action_13 (40) = happyShift action_18
action_13 _ = happyFail (happyExpListPerState 13)

action_14 (40) = happyShift action_17
action_14 _ = happyFail (happyExpListPerState 14)

action_15 (29) = happyShift action_16
action_15 _ = happyFail (happyExpListPerState 15)

action_16 (19) = happyShift action_22
action_16 (20) = happyShift action_23
action_16 (21) = happyShift action_24
action_16 (26) = happyShift action_25
action_16 (27) = happyShift action_26
action_16 (28) = happyShift action_27
action_16 (34) = happyShift action_28
action_16 (40) = happyShift action_29
action_16 (8) = happyGoto action_56
action_16 _ = happyFail (happyExpListPerState 16)

action_17 (26) = happyShift action_55
action_17 _ = happyFail (happyExpListPerState 17)

action_18 (26) = happyShift action_54
action_18 _ = happyFail (happyExpListPerState 18)

action_19 (19) = happyShift action_22
action_19 (20) = happyShift action_23
action_19 (21) = happyShift action_24
action_19 (26) = happyShift action_25
action_19 (27) = happyShift action_26
action_19 (28) = happyShift action_27
action_19 (34) = happyShift action_28
action_19 (40) = happyShift action_29
action_19 (8) = happyGoto action_53
action_19 _ = happyFail (happyExpListPerState 19)

action_20 (19) = happyShift action_22
action_20 (20) = happyShift action_23
action_20 (21) = happyShift action_24
action_20 (26) = happyShift action_25
action_20 (27) = happyShift action_26
action_20 (28) = happyShift action_27
action_20 (34) = happyShift action_28
action_20 (40) = happyShift action_29
action_20 (8) = happyGoto action_52
action_20 _ = happyFail (happyExpListPerState 20)

action_21 (16) = happyShift action_51
action_21 (17) = happyShift action_36
action_21 (18) = happyShift action_37
action_21 (30) = happyShift action_38
action_21 (31) = happyShift action_39
action_21 (32) = happyShift action_40
action_21 (33) = happyShift action_41
action_21 (34) = happyShift action_42
action_21 (35) = happyShift action_43
action_21 (36) = happyShift action_44
action_21 (37) = happyShift action_45
action_21 (38) = happyShift action_46
action_21 (39) = happyShift action_47
action_21 _ = happyFail (happyExpListPerState 21)

action_22 (19) = happyShift action_22
action_22 (20) = happyShift action_23
action_22 (21) = happyShift action_24
action_22 (26) = happyShift action_25
action_22 (27) = happyShift action_26
action_22 (28) = happyShift action_27
action_22 (34) = happyShift action_28
action_22 (40) = happyShift action_29
action_22 (8) = happyGoto action_50
action_22 _ = happyFail (happyExpListPerState 22)

action_23 _ = happyReduce_18

action_24 _ = happyReduce_19

action_25 _ = happyReduce_15

action_26 _ = happyReduce_16

action_27 _ = happyReduce_17

action_28 (19) = happyShift action_22
action_28 (20) = happyShift action_23
action_28 (21) = happyShift action_24
action_28 (26) = happyShift action_25
action_28 (27) = happyShift action_26
action_28 (28) = happyShift action_27
action_28 (34) = happyShift action_28
action_28 (40) = happyShift action_29
action_28 (8) = happyGoto action_49
action_28 _ = happyFail (happyExpListPerState 28)

action_29 (19) = happyShift action_22
action_29 (20) = happyShift action_23
action_29 (21) = happyShift action_24
action_29 (26) = happyShift action_25
action_29 (27) = happyShift action_26
action_29 (28) = happyShift action_27
action_29 (34) = happyShift action_28
action_29 (40) = happyShift action_29
action_29 (8) = happyGoto action_48
action_29 _ = happyFail (happyExpListPerState 29)

action_30 (13) = happyShift action_35
action_30 (17) = happyShift action_36
action_30 (18) = happyShift action_37
action_30 (30) = happyShift action_38
action_30 (31) = happyShift action_39
action_30 (32) = happyShift action_40
action_30 (33) = happyShift action_41
action_30 (34) = happyShift action_42
action_30 (35) = happyShift action_43
action_30 (36) = happyShift action_44
action_30 (37) = happyShift action_45
action_30 (38) = happyShift action_46
action_30 (39) = happyShift action_47
action_30 _ = happyFail (happyExpListPerState 30)

action_31 (12) = happyShift action_9
action_31 (15) = happyShift action_10
action_31 (22) = happyShift action_11
action_31 (23) = happyShift action_12
action_31 (24) = happyShift action_13
action_31 (25) = happyShift action_14
action_31 (26) = happyShift action_15
action_31 (5) = happyGoto action_34
action_31 (7) = happyGoto action_8
action_31 _ = happyReduce_3

action_32 (43) = happyShift action_33
action_32 _ = happyFail (happyExpListPerState 32)

action_33 _ = happyReduce_1

action_34 _ = happyReduce_4

action_35 (10) = happyShift action_63
action_35 (12) = happyShift action_9
action_35 (15) = happyShift action_10
action_35 (22) = happyShift action_11
action_35 (23) = happyShift action_12
action_35 (24) = happyShift action_13
action_35 (25) = happyShift action_14
action_35 (26) = happyShift action_15
action_35 (6) = happyGoto action_77
action_35 (7) = happyGoto action_62
action_35 _ = happyFail (happyExpListPerState 35)

action_36 (19) = happyShift action_22
action_36 (20) = happyShift action_23
action_36 (21) = happyShift action_24
action_36 (26) = happyShift action_25
action_36 (27) = happyShift action_26
action_36 (28) = happyShift action_27
action_36 (34) = happyShift action_28
action_36 (40) = happyShift action_29
action_36 (8) = happyGoto action_76
action_36 _ = happyFail (happyExpListPerState 36)

action_37 (19) = happyShift action_22
action_37 (20) = happyShift action_23
action_37 (21) = happyShift action_24
action_37 (26) = happyShift action_25
action_37 (27) = happyShift action_26
action_37 (28) = happyShift action_27
action_37 (34) = happyShift action_28
action_37 (40) = happyShift action_29
action_37 (8) = happyGoto action_75
action_37 _ = happyFail (happyExpListPerState 37)

action_38 (19) = happyShift action_22
action_38 (20) = happyShift action_23
action_38 (21) = happyShift action_24
action_38 (26) = happyShift action_25
action_38 (27) = happyShift action_26
action_38 (28) = happyShift action_27
action_38 (34) = happyShift action_28
action_38 (40) = happyShift action_29
action_38 (8) = happyGoto action_74
action_38 _ = happyFail (happyExpListPerState 38)

action_39 (19) = happyShift action_22
action_39 (20) = happyShift action_23
action_39 (21) = happyShift action_24
action_39 (26) = happyShift action_25
action_39 (27) = happyShift action_26
action_39 (28) = happyShift action_27
action_39 (34) = happyShift action_28
action_39 (40) = happyShift action_29
action_39 (8) = happyGoto action_73
action_39 _ = happyFail (happyExpListPerState 39)

action_40 (19) = happyShift action_22
action_40 (20) = happyShift action_23
action_40 (21) = happyShift action_24
action_40 (26) = happyShift action_25
action_40 (27) = happyShift action_26
action_40 (28) = happyShift action_27
action_40 (34) = happyShift action_28
action_40 (40) = happyShift action_29
action_40 (8) = happyGoto action_72
action_40 _ = happyFail (happyExpListPerState 40)

action_41 (19) = happyShift action_22
action_41 (20) = happyShift action_23
action_41 (21) = happyShift action_24
action_41 (26) = happyShift action_25
action_41 (27) = happyShift action_26
action_41 (28) = happyShift action_27
action_41 (34) = happyShift action_28
action_41 (40) = happyShift action_29
action_41 (8) = happyGoto action_71
action_41 _ = happyFail (happyExpListPerState 41)

action_42 (19) = happyShift action_22
action_42 (20) = happyShift action_23
action_42 (21) = happyShift action_24
action_42 (26) = happyShift action_25
action_42 (27) = happyShift action_26
action_42 (28) = happyShift action_27
action_42 (34) = happyShift action_28
action_42 (40) = happyShift action_29
action_42 (8) = happyGoto action_70
action_42 _ = happyFail (happyExpListPerState 42)

action_43 (19) = happyShift action_22
action_43 (20) = happyShift action_23
action_43 (21) = happyShift action_24
action_43 (26) = happyShift action_25
action_43 (27) = happyShift action_26
action_43 (28) = happyShift action_27
action_43 (34) = happyShift action_28
action_43 (40) = happyShift action_29
action_43 (8) = happyGoto action_69
action_43 _ = happyFail (happyExpListPerState 43)

action_44 (19) = happyShift action_22
action_44 (20) = happyShift action_23
action_44 (21) = happyShift action_24
action_44 (26) = happyShift action_25
action_44 (27) = happyShift action_26
action_44 (28) = happyShift action_27
action_44 (34) = happyShift action_28
action_44 (40) = happyShift action_29
action_44 (8) = happyGoto action_68
action_44 _ = happyFail (happyExpListPerState 44)

action_45 (19) = happyShift action_22
action_45 (20) = happyShift action_23
action_45 (21) = happyShift action_24
action_45 (26) = happyShift action_25
action_45 (27) = happyShift action_26
action_45 (28) = happyShift action_27
action_45 (34) = happyShift action_28
action_45 (40) = happyShift action_29
action_45 (8) = happyGoto action_67
action_45 _ = happyFail (happyExpListPerState 45)

action_46 (19) = happyShift action_22
action_46 (20) = happyShift action_23
action_46 (21) = happyShift action_24
action_46 (26) = happyShift action_25
action_46 (27) = happyShift action_26
action_46 (28) = happyShift action_27
action_46 (34) = happyShift action_28
action_46 (40) = happyShift action_29
action_46 (8) = happyGoto action_66
action_46 _ = happyFail (happyExpListPerState 46)

action_47 (19) = happyShift action_22
action_47 (20) = happyShift action_23
action_47 (21) = happyShift action_24
action_47 (26) = happyShift action_25
action_47 (27) = happyShift action_26
action_47 (28) = happyShift action_27
action_47 (34) = happyShift action_28
action_47 (40) = happyShift action_29
action_47 (8) = happyGoto action_65
action_47 _ = happyFail (happyExpListPerState 47)

action_48 (17) = happyShift action_36
action_48 (18) = happyShift action_37
action_48 (30) = happyShift action_38
action_48 (31) = happyShift action_39
action_48 (32) = happyShift action_40
action_48 (33) = happyShift action_41
action_48 (34) = happyShift action_42
action_48 (35) = happyShift action_43
action_48 (36) = happyShift action_44
action_48 (37) = happyShift action_45
action_48 (38) = happyShift action_46
action_48 (39) = happyShift action_47
action_48 (41) = happyShift action_64
action_48 _ = happyFail (happyExpListPerState 48)

action_49 _ = happyReduce_33

action_50 _ = happyReduce_32

action_51 (10) = happyShift action_63
action_51 (12) = happyShift action_9
action_51 (15) = happyShift action_10
action_51 (22) = happyShift action_11
action_51 (23) = happyShift action_12
action_51 (24) = happyShift action_13
action_51 (25) = happyShift action_14
action_51 (26) = happyShift action_15
action_51 (6) = happyGoto action_61
action_51 (7) = happyGoto action_62
action_51 _ = happyFail (happyExpListPerState 51)

action_52 (17) = happyShift action_36
action_52 (18) = happyShift action_37
action_52 (30) = happyShift action_38
action_52 (31) = happyShift action_39
action_52 (32) = happyShift action_40
action_52 (33) = happyShift action_41
action_52 (34) = happyShift action_42
action_52 (35) = happyShift action_43
action_52 (36) = happyShift action_44
action_52 (37) = happyShift action_45
action_52 (38) = happyShift action_46
action_52 (39) = happyShift action_47
action_52 (41) = happyShift action_60
action_52 _ = happyFail (happyExpListPerState 52)

action_53 (17) = happyShift action_36
action_53 (18) = happyShift action_37
action_53 (30) = happyShift action_38
action_53 (31) = happyShift action_39
action_53 (32) = happyShift action_40
action_53 (33) = happyShift action_41
action_53 (34) = happyShift action_42
action_53 (35) = happyShift action_43
action_53 (36) = happyShift action_44
action_53 (37) = happyShift action_45
action_53 (38) = happyShift action_46
action_53 (39) = happyShift action_47
action_53 (41) = happyShift action_59
action_53 _ = happyFail (happyExpListPerState 53)

action_54 (41) = happyShift action_58
action_54 _ = happyFail (happyExpListPerState 54)

action_55 (41) = happyShift action_57
action_55 _ = happyFail (happyExpListPerState 55)

action_56 (17) = happyShift action_36
action_56 (18) = happyShift action_37
action_56 (30) = happyShift action_38
action_56 (31) = happyShift action_39
action_56 (32) = happyShift action_40
action_56 (33) = happyShift action_41
action_56 (34) = happyShift action_42
action_56 (35) = happyShift action_43
action_56 (36) = happyShift action_44
action_56 (37) = happyShift action_45
action_56 (38) = happyShift action_46
action_56 (39) = happyShift action_47
action_56 _ = happyReduce_7

action_57 _ = happyReduce_14

action_58 _ = happyReduce_13

action_59 _ = happyReduce_12

action_60 _ = happyReduce_11

action_61 _ = happyReduce_10

action_62 _ = happyReduce_5

action_63 (12) = happyShift action_9
action_63 (15) = happyShift action_10
action_63 (22) = happyShift action_11
action_63 (23) = happyShift action_12
action_63 (24) = happyShift action_13
action_63 (25) = happyShift action_14
action_63 (26) = happyShift action_15
action_63 (5) = happyGoto action_79
action_63 (7) = happyGoto action_8
action_63 _ = happyFail (happyExpListPerState 63)

action_64 _ = happyReduce_34

action_65 (30) = happyFail []
action_65 (31) = happyFail []
action_65 (32) = happyFail []
action_65 (33) = happyShift action_41
action_65 (34) = happyShift action_42
action_65 (35) = happyShift action_43
action_65 (36) = happyShift action_44
action_65 (37) = happyFail []
action_65 (38) = happyFail []
action_65 (39) = happyFail []
action_65 _ = happyReduce_28

action_66 (30) = happyFail []
action_66 (31) = happyFail []
action_66 (32) = happyFail []
action_66 (33) = happyShift action_41
action_66 (34) = happyShift action_42
action_66 (35) = happyShift action_43
action_66 (36) = happyShift action_44
action_66 (37) = happyFail []
action_66 (38) = happyFail []
action_66 (39) = happyFail []
action_66 _ = happyReduce_26

action_67 (30) = happyFail []
action_67 (31) = happyFail []
action_67 (32) = happyFail []
action_67 (33) = happyShift action_41
action_67 (34) = happyShift action_42
action_67 (35) = happyShift action_43
action_67 (36) = happyShift action_44
action_67 (37) = happyFail []
action_67 (38) = happyFail []
action_67 (39) = happyFail []
action_67 _ = happyReduce_24

action_68 _ = happyReduce_23

action_69 _ = happyReduce_22

action_70 (35) = happyShift action_43
action_70 (36) = happyShift action_44
action_70 _ = happyReduce_21

action_71 (35) = happyShift action_43
action_71 (36) = happyShift action_44
action_71 _ = happyReduce_20

action_72 (30) = happyFail []
action_72 (31) = happyFail []
action_72 (32) = happyFail []
action_72 (33) = happyShift action_41
action_72 (34) = happyShift action_42
action_72 (35) = happyShift action_43
action_72 (36) = happyShift action_44
action_72 (37) = happyFail []
action_72 (38) = happyFail []
action_72 (39) = happyFail []
action_72 _ = happyReduce_29

action_73 (30) = happyFail []
action_73 (31) = happyFail []
action_73 (32) = happyFail []
action_73 (33) = happyShift action_41
action_73 (34) = happyShift action_42
action_73 (35) = happyShift action_43
action_73 (36) = happyShift action_44
action_73 (37) = happyFail []
action_73 (38) = happyFail []
action_73 (39) = happyFail []
action_73 _ = happyReduce_27

action_74 (30) = happyFail []
action_74 (31) = happyFail []
action_74 (32) = happyFail []
action_74 (33) = happyShift action_41
action_74 (34) = happyShift action_42
action_74 (35) = happyShift action_43
action_74 (36) = happyShift action_44
action_74 (37) = happyFail []
action_74 (38) = happyFail []
action_74 (39) = happyFail []
action_74 _ = happyReduce_25

action_75 (17) = happyShift action_36
action_75 (30) = happyShift action_38
action_75 (31) = happyShift action_39
action_75 (32) = happyShift action_40
action_75 (33) = happyShift action_41
action_75 (34) = happyShift action_42
action_75 (35) = happyShift action_43
action_75 (36) = happyShift action_44
action_75 (37) = happyShift action_45
action_75 (38) = happyShift action_46
action_75 (39) = happyShift action_47
action_75 _ = happyReduce_31

action_76 (30) = happyShift action_38
action_76 (31) = happyShift action_39
action_76 (32) = happyShift action_40
action_76 (33) = happyShift action_41
action_76 (34) = happyShift action_42
action_76 (35) = happyShift action_43
action_76 (36) = happyShift action_44
action_76 (37) = happyShift action_45
action_76 (38) = happyShift action_46
action_76 (39) = happyShift action_47
action_76 _ = happyReduce_30

action_77 (14) = happyShift action_78
action_77 _ = happyReduce_8

action_78 (10) = happyShift action_63
action_78 (12) = happyShift action_9
action_78 (15) = happyShift action_10
action_78 (22) = happyShift action_11
action_78 (23) = happyShift action_12
action_78 (24) = happyShift action_13
action_78 (25) = happyShift action_14
action_78 (26) = happyShift action_15
action_78 (6) = happyGoto action_81
action_78 (7) = happyGoto action_62
action_78 _ = happyFail (happyExpListPerState 78)

action_79 (11) = happyShift action_80
action_79 _ = happyFail (happyExpListPerState 79)

action_80 _ = happyReduce_6

action_81 _ = happyReduce_9

happyReduce_1 = happyReduce 7 4 happyReduction_1
happyReduction_1 (_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn5  happy_var_5) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TokenId happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn4
		 (Program happy_var_2 happy_var_5
	) `HappyStk` happyRest

happyReduce_2 = happySpecReduce_1  5 happyReduction_2
happyReduction_2 (HappyAbsSyn7  happy_var_1)
	 =  HappyAbsSyn5
		 ([happy_var_1]
	)
happyReduction_2 _  = notHappyAtAll 

happyReduce_3 = happySpecReduce_2  5 happyReduction_3
happyReduction_3 _
	(HappyAbsSyn7  happy_var_1)
	 =  HappyAbsSyn5
		 ([happy_var_1]
	)
happyReduction_3 _ _  = notHappyAtAll 

happyReduce_4 = happySpecReduce_3  5 happyReduction_4
happyReduction_4 (HappyAbsSyn5  happy_var_3)
	_
	(HappyAbsSyn7  happy_var_1)
	 =  HappyAbsSyn5
		 (happy_var_1 : happy_var_3
	)
happyReduction_4 _ _ _  = notHappyAtAll 

happyReduce_5 = happySpecReduce_1  6 happyReduction_5
happyReduction_5 (HappyAbsSyn7  happy_var_1)
	 =  HappyAbsSyn6
		 ([happy_var_1]
	)
happyReduction_5 _  = notHappyAtAll 

happyReduce_6 = happySpecReduce_3  6 happyReduction_6
happyReduction_6 _
	(HappyAbsSyn5  happy_var_2)
	_
	 =  HappyAbsSyn6
		 (happy_var_2
	)
happyReduction_6 _ _ _  = notHappyAtAll 

happyReduce_7 = happySpecReduce_3  7 happyReduction_7
happyReduction_7 (HappyAbsSyn8  happy_var_3)
	_
	(HappyTerminal (TokenId happy_var_1))
	 =  HappyAbsSyn7
		 (Assignment happy_var_1 happy_var_3
	)
happyReduction_7 _ _ _  = notHappyAtAll 

happyReduce_8 = happyReduce 4 7 happyReduction_8
happyReduction_8 ((HappyAbsSyn6  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn8  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (If happy_var_2 happy_var_4 Nothing
	) `HappyStk` happyRest

happyReduce_9 = happyReduce 6 7 happyReduction_9
happyReduction_9 ((HappyAbsSyn6  happy_var_6) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn6  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn8  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (If happy_var_2 happy_var_4 (Just happy_var_6)
	) `HappyStk` happyRest

happyReduce_10 = happyReduce 4 7 happyReduction_10
happyReduction_10 ((HappyAbsSyn6  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn8  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (While happy_var_2 happy_var_4
	) `HappyStk` happyRest

happyReduce_11 = happyReduce 4 7 happyReduction_11
happyReduction_11 (_ `HappyStk`
	(HappyAbsSyn8  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (Write happy_var_3
	) `HappyStk` happyRest

happyReduce_12 = happyReduce 4 7 happyReduction_12
happyReduction_12 (_ `HappyStk`
	(HappyAbsSyn8  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (WriteLn happy_var_3
	) `HappyStk` happyRest

happyReduce_13 = happyReduce 4 7 happyReduction_13
happyReduction_13 (_ `HappyStk`
	(HappyTerminal (TokenId happy_var_3)) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (Read happy_var_3
	) `HappyStk` happyRest

happyReduce_14 = happyReduce 4 7 happyReduction_14
happyReduction_14 (_ `HappyStk`
	(HappyTerminal (TokenId happy_var_3)) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (ReadLn happy_var_3
	) `HappyStk` happyRest

happyReduce_15 = happySpecReduce_1  8 happyReduction_15
happyReduction_15 (HappyTerminal (TokenId happy_var_1))
	 =  HappyAbsSyn8
		 (Var happy_var_1
	)
happyReduction_15 _  = notHappyAtAll 

happyReduce_16 = happySpecReduce_1  8 happyReduction_16
happyReduction_16 (HappyTerminal (TokenInt happy_var_1))
	 =  HappyAbsSyn8
		 (IntLit happy_var_1
	)
happyReduction_16 _  = notHappyAtAll 

happyReduce_17 = happySpecReduce_1  8 happyReduction_17
happyReduction_17 (HappyTerminal (TokenString happy_var_1))
	 =  HappyAbsSyn8
		 (StrLit happy_var_1
	)
happyReduction_17 _  = notHappyAtAll 

happyReduce_18 = happySpecReduce_1  8 happyReduction_18
happyReduction_18 _
	 =  HappyAbsSyn8
		 (BoolLit True
	)

happyReduce_19 = happySpecReduce_1  8 happyReduction_19
happyReduction_19 _
	 =  HappyAbsSyn8
		 (BoolLit False
	)

happyReduce_20 = happySpecReduce_3  8 happyReduction_20
happyReduction_20 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Add happy_var_1 happy_var_3
	)
happyReduction_20 _ _ _  = notHappyAtAll 

happyReduce_21 = happySpecReduce_3  8 happyReduction_21
happyReduction_21 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Sub happy_var_1 happy_var_3
	)
happyReduction_21 _ _ _  = notHappyAtAll 

happyReduce_22 = happySpecReduce_3  8 happyReduction_22
happyReduction_22 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Mul happy_var_1 happy_var_3
	)
happyReduction_22 _ _ _  = notHappyAtAll 

happyReduce_23 = happySpecReduce_3  8 happyReduction_23
happyReduction_23 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Div happy_var_1 happy_var_3
	)
happyReduction_23 _ _ _  = notHappyAtAll 

happyReduce_24 = happySpecReduce_3  8 happyReduction_24
happyReduction_24 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Equal happy_var_1 happy_var_3
	)
happyReduction_24 _ _ _  = notHappyAtAll 

happyReduce_25 = happySpecReduce_3  8 happyReduction_25
happyReduction_25 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp NotEqual happy_var_1 happy_var_3
	)
happyReduction_25 _ _ _  = notHappyAtAll 

happyReduce_26 = happySpecReduce_3  8 happyReduction_26
happyReduction_26 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Lt happy_var_1 happy_var_3
	)
happyReduction_26 _ _ _  = notHappyAtAll 

happyReduce_27 = happySpecReduce_3  8 happyReduction_27
happyReduction_27 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Leq happy_var_1 happy_var_3
	)
happyReduction_27 _ _ _  = notHappyAtAll 

happyReduce_28 = happySpecReduce_3  8 happyReduction_28
happyReduction_28 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Gt happy_var_1 happy_var_3
	)
happyReduction_28 _ _ _  = notHappyAtAll 

happyReduce_29 = happySpecReduce_3  8 happyReduction_29
happyReduction_29 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Geq happy_var_1 happy_var_3
	)
happyReduction_29 _ _ _  = notHappyAtAll 

happyReduce_30 = happySpecReduce_3  8 happyReduction_30
happyReduction_30 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp And happy_var_1 happy_var_3
	)
happyReduction_30 _ _ _  = notHappyAtAll 

happyReduce_31 = happySpecReduce_3  8 happyReduction_31
happyReduction_31 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (BinOp Or happy_var_1 happy_var_3
	)
happyReduction_31 _ _ _  = notHappyAtAll 

happyReduce_32 = happySpecReduce_2  8 happyReduction_32
happyReduction_32 (HappyAbsSyn8  happy_var_2)
	_
	 =  HappyAbsSyn8
		 (UnOp Not happy_var_2
	)
happyReduction_32 _ _  = notHappyAtAll 

happyReduce_33 = happySpecReduce_2  8 happyReduction_33
happyReduction_33 (HappyAbsSyn8  happy_var_2)
	_
	 =  HappyAbsSyn8
		 (UnOp Neg happy_var_2
	)
happyReduction_33 _ _  = notHappyAtAll 

happyReduce_34 = happySpecReduce_3  8 happyReduction_34
happyReduction_34 _
	(HappyAbsSyn8  happy_var_2)
	_
	 =  HappyAbsSyn8
		 (happy_var_2
	)
happyReduction_34 _ _ _  = notHappyAtAll 

happyNewToken action sts stk [] =
	action 44 44 notHappyAtAll (HappyState action) sts stk []

happyNewToken action sts stk (tk:tks) =
	let cont i = action i i tk (HappyState action) sts stk tks in
	case tk of {
	TokenProgram -> cont 9;
	TokenBegin -> cont 10;
	TokenEnd -> cont 11;
	TokenIf -> cont 12;
	TokenThen -> cont 13;
	TokenElse -> cont 14;
	TokenWhile -> cont 15;
	TokenDo -> cont 16;
	TokenAnd -> cont 17;
	TokenOr -> cont 18;
	TokenNot -> cont 19;
	TokenTrue -> cont 20;
	TokenFalse -> cont 21;
	TokenWrite -> cont 22;
	TokenWriteln -> cont 23;
	TokenRead -> cont 24;
	TokenReadln -> cont 25;
	TokenId happy_dollar_dollar -> cont 26;
	TokenInt happy_dollar_dollar -> cont 27;
	TokenString happy_dollar_dollar -> cont 28;
	TokenAssign -> cont 29;
	TokenNeq -> cont 30;
	TokenLeq -> cont 31;
	TokenGeq -> cont 32;
	TokenPlus -> cont 33;
	TokenMinus -> cont 34;
	TokenTimes -> cont 35;
	TokenDiv -> cont 36;
	TokenEq -> cont 37;
	TokenLt -> cont 38;
	TokenGt -> cont 39;
	TokenLParen -> cont 40;
	TokenRParen -> cont 41;
	TokenSemicolon -> cont 42;
	TokenDot -> cont 43;
	_ -> happyError' ((tk:tks), [])
	}

happyError_ explist 44 tk tks = happyError' (tks, explist)
happyError_ explist _ tk tks = happyError' ((tk:tks), explist)

newtype HappyIdentity a = HappyIdentity a
happyIdentity = HappyIdentity
happyRunIdentity (HappyIdentity a) = a

instance Prelude.Functor HappyIdentity where
    fmap f (HappyIdentity a) = HappyIdentity (f a)

instance Applicative HappyIdentity where
    pure  = HappyIdentity
    (<*>) = ap
instance Prelude.Monad HappyIdentity where
    return = pure
    (HappyIdentity p) >>= q = q p

happyThen :: () => HappyIdentity a -> (a -> HappyIdentity b) -> HappyIdentity b
happyThen = (Prelude.>>=)
happyReturn :: () => a -> HappyIdentity a
happyReturn = (Prelude.return)
happyThen1 m k tks = (Prelude.>>=) m (\a -> k a tks)
happyReturn1 :: () => a -> b -> HappyIdentity a
happyReturn1 = \a tks -> (Prelude.return) a
happyError' :: () => ([(Token)], [Prelude.String]) -> HappyIdentity a
happyError' = HappyIdentity Prelude.. (\(tokens, _) -> parseError tokens)
parse tks = happyRunIdentity happySomeParser where
 happySomeParser = happyThen (happyParse action_0 tks) (\x -> case x of {HappyAbsSyn4 z -> happyReturn z; _other -> notHappyAtAll })

happySeq = happyDontSeq


parseError :: [Token] -> a
parseError tokens = error ("Erro sintático perto de: " ++ show (take 10 tokens))
{-# LINE 1 "templates/GenericTemplate.hs" #-}
-- $Id: GenericTemplate.hs,v 1.26 2005/01/14 14:47:22 simonmar Exp $










































data Happy_IntList = HappyCons Prelude.Int Happy_IntList








































infixr 9 `HappyStk`
data HappyStk a = HappyStk a (HappyStk a)

-----------------------------------------------------------------------------
-- starting the parse

happyParse start_state = happyNewToken start_state notHappyAtAll notHappyAtAll

-----------------------------------------------------------------------------
-- Accepting the parse

-- If the current token is ERROR_TOK, it means we've just accepted a partial
-- parse (a %partial parser).  We must ignore the saved token on the top of
-- the stack in this case.
happyAccept (1) tk st sts (_ `HappyStk` ans `HappyStk` _) =
        happyReturn1 ans
happyAccept j tk st sts (HappyStk ans _) = 
         (happyReturn1 ans)

-----------------------------------------------------------------------------
-- Arrays only: do the next action









































indexShortOffAddr arr off = arr Happy_Data_Array.! off


{-# INLINE happyLt #-}
happyLt x y = (x Prelude.< y)






readArrayBit arr bit =
    Bits.testBit (indexShortOffAddr arr (bit `Prelude.div` 16)) (bit `Prelude.mod` 16)






-----------------------------------------------------------------------------
-- HappyState data type (not arrays)



newtype HappyState b c = HappyState
        (Prelude.Int ->                    -- token number
         Prelude.Int ->                    -- token number (yes, again)
         b ->                           -- token semantic value
         HappyState b c ->              -- current state
         [HappyState b c] ->            -- state stack
         c)



-----------------------------------------------------------------------------
-- Shifting a token

happyShift new_state (1) tk st sts stk@(x `HappyStk` _) =
     let i = (case x of { HappyErrorToken (i) -> i }) in
--     trace "shifting the error token" $
     new_state i i tk (HappyState (new_state)) ((st):(sts)) (stk)

happyShift new_state i tk st sts stk =
     happyNewToken new_state ((st):(sts)) ((HappyTerminal (tk))`HappyStk`stk)

-- happyReduce is specialised for the common cases.

happySpecReduce_0 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_0 nt fn j tk st@((HappyState (action))) sts stk
     = action nt j tk st ((st):(sts)) (fn `HappyStk` stk)

happySpecReduce_1 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_1 nt fn j tk _ sts@(((st@(HappyState (action))):(_))) (v1`HappyStk`stk')
     = let r = fn v1 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_2 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_2 nt fn j tk _ ((_):(sts@(((st@(HappyState (action))):(_))))) (v1`HappyStk`v2`HappyStk`stk')
     = let r = fn v1 v2 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_3 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_3 nt fn j tk _ ((_):(((_):(sts@(((st@(HappyState (action))):(_))))))) (v1`HappyStk`v2`HappyStk`v3`HappyStk`stk')
     = let r = fn v1 v2 v3 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happyReduce k i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happyReduce k nt fn j tk st sts stk
     = case happyDrop (k Prelude.- ((1) :: Prelude.Int)) sts of
         sts1@(((st1@(HappyState (action))):(_))) ->
                let r = fn stk in  -- it doesn't hurt to always seq here...
                happyDoSeq r (action nt j tk st1 sts1 r)

happyMonadReduce k nt fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happyMonadReduce k nt fn j tk st sts stk =
      case happyDrop k ((st):(sts)) of
        sts1@(((st1@(HappyState (action))):(_))) ->
          let drop_stk = happyDropStk k stk in
          happyThen1 (fn stk tk) (\r -> action nt j tk st1 sts1 (r `HappyStk` drop_stk))

happyMonad2Reduce k nt fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happyMonad2Reduce k nt fn j tk st sts stk =
      case happyDrop k ((st):(sts)) of
        sts1@(((st1@(HappyState (action))):(_))) ->
         let drop_stk = happyDropStk k stk





             _ = nt :: Prelude.Int
             new_state = action

          in
          happyThen1 (fn stk tk) (\r -> happyNewToken new_state sts1 (r `HappyStk` drop_stk))

happyDrop (0) l = l
happyDrop n ((_):(t)) = happyDrop (n Prelude.- ((1) :: Prelude.Int)) t

happyDropStk (0) l = l
happyDropStk n (x `HappyStk` xs) = happyDropStk (n Prelude.- ((1)::Prelude.Int)) xs

-----------------------------------------------------------------------------
-- Moving to a new state after a reduction









happyGoto action j tk st = action j j tk (HappyState action)


-----------------------------------------------------------------------------
-- Error recovery (ERROR_TOK is the error token)

-- parse error if we are in recovery and we fail again
happyFail explist (1) tk old_st _ stk@(x `HappyStk` _) =
     let i = (case x of { HappyErrorToken (i) -> i }) in
--      trace "failing" $ 
        happyError_ explist i tk

{-  We don't need state discarding for our restricted implementation of
    "error".  In fact, it can cause some bogus parses, so I've disabled it
    for now --SDM

-- discard a state
happyFail  ERROR_TOK tk old_st CONS(HAPPYSTATE(action),sts) 
                                                (saved_tok `HappyStk` _ `HappyStk` stk) =
--      trace ("discarding state, depth " ++ show (length stk))  $
        DO_ACTION(action,ERROR_TOK,tk,sts,(saved_tok`HappyStk`stk))
-}

-- Enter error recovery: generate an error token,
--                       save the old token and carry on.
happyFail explist i tk (HappyState (action)) sts stk =
--      trace "entering error recovery" $
        action (1) (1) tk (HappyState (action)) sts ((HappyErrorToken (i)) `HappyStk` stk)

-- Internal happy errors:

notHappyAtAll :: a
notHappyAtAll = Prelude.error "Internal Happy error\n"

-----------------------------------------------------------------------------
-- Hack to get the typechecker to accept our action functions







-----------------------------------------------------------------------------
-- Seq-ing.  If the --strict flag is given, then Happy emits 
--      happySeq = happyDoSeq
-- otherwise it emits
--      happySeq = happyDontSeq

happyDoSeq, happyDontSeq :: a -> b -> b
happyDoSeq   a b = a `Prelude.seq` b
happyDontSeq a b = b

-----------------------------------------------------------------------------
-- Don't inline any functions from the template.  GHC has a nasty habit
-- of deciding to inline happyGoto everywhere, which increases the size of
-- the generated parser quite a bit.









{-# NOINLINE happyShift #-}
{-# NOINLINE happySpecReduce_0 #-}
{-# NOINLINE happySpecReduce_1 #-}
{-# NOINLINE happySpecReduce_2 #-}
{-# NOINLINE happySpecReduce_3 #-}
{-# NOINLINE happyReduce #-}
{-# NOINLINE happyMonadReduce #-}
{-# NOINLINE happyGoto #-}
{-# NOINLINE happyFail #-}

-- end of Happy Template.
