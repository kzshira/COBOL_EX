$SET SOURCEFORMAT"FREE"
*> *****************************************************************
*> Author:
*> Date:
*> Purpose:
*> Tectonics: cobc
*> *****************************************************************
IDENTIFICATION DIVISION.
PROGRAM-ID. IREKO-SAMPLE2.

DATA DIVISION.
FILE SECTION.

WORKING-STORAGE SECTION.
*>-------------------------------------------
*> 作業用変数
*>-------------------------------------------
01  WORKING-AREA.
    *> コンソール入力バッファ
    03  CONSOLE-INPUT   PIC X(1).

PROCEDURE DIVISION.
*>-------------------------------------------
*> 主手続
*>-------------------------------------------
MAIN-PROCEDURE.
    *> コンソール入力エリアの初期化
    MOVE SPACE TO CONSOLE-INPUT
    PERFORM EXEC-INPUT-PROC
    STOP RUN.

*>-------------------------------------------
*> コンソール表示＆入力処理
*>-------------------------------------------
EXEC-INPUT-PROC.
    DISPLAY "1桁の商品コードを入力してください"
    ACCEPT CONSOLE-INPUT FROM CONSOLE
    
    *> 範囲チェックと商品名の表示
    IF (CONSOLE-INPUT >= "1") AND (CONSOLE-INPUT <= "5") THEN
        *> 商品名の表示
        PERFORM EXEC-DISPLAY-PROC
    ELSE
        DISPLAY "該当する商品がありません"
        GO TO EXEC-INPUT-PROC  *> 再入力
    END-IF
    .

*>-------------------------------------------
*> 商品名の表示処理
*>-------------------------------------------
EXEC-DISPLAY-PROC.
    *> 商品名の表示
    EVALUATE CONSOLE-INPUT
        WHEN "1"
            DISPLAY "みかん"
        WHEN "2"
            DISPLAY "りんご"
        WHEN "3"
            DISPLAY "ばなな"
        WHEN "4"
            DISPLAY "すいか"
        WHEN "5"
            DISPLAY "めろん"
    END-EVALUATE
    .

END PROGRAM IREKO-SAMPLE2.
*> ファイルの最後に改行を追加
