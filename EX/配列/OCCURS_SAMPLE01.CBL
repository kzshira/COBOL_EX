       IDENTIFICATION DIVISION.
       PROGRAM-ID. OCCURS_SAMPLE01.
      * ENVIRONMENT DIVISION.
      * CONFIGURATION SECTION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *----------------------------------------------------
      * 固定長の配列を定義
      *----------------------------------------------------
       01 WORK-ITEM-1.
         03 WORK-DATA PIC X(12) VALUE "OCCURS_TEST" OCCURS 5 TIMES.
      *----------------------------------------------------
      * 可変長の配列を定義
      *----------------------------------------------------
       01 WORK-ITEM-2.
         03 WORK-SIZE PIC 9(01).
         03 FRUITS OCCURS 0 TO 5
            DEPENDING ON WORK-SIZE.
           05 ITEM PIC X(10).
       PROCEDURE DIVISION.
       MAIN.
      *----------------------------------------------------
      * 配列処理
      *----------------------------------------------------
      * 配列の初期化
       SET WORK-SIZE TO 5.
       MOVE "apple" TO ITEM(1).
       MOVE "orange" TO ITEM(2).
       MOVE "banana" TO ITEM(3).
       MOVE "pineapple" TO ITEM(4).
       MOVE "melon" TO ITEM(5).
      *----------------------------------------------------
      * 結果を出力
      *----------------------------------------------------
       DISPLAY "WORK-ITEM-1 : "WORK-ITEM-1.
       DISPLAY "ITEM(1) : "ITEM(1).
       DISPLAY "ITEM(2) : "ITEM(2).
       DISPLAY "ITEM(3) : "ITEM(3).
       DISPLAY "ITEM(4) : "ITEM(4).
       DISPLAY "ITEM(5) : "ITEM(5).
       STOP RUN.
       