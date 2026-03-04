      * EX6にコントロールブレイクでの小計出力を追加
       IDENTIFICATION DIVISION.
       PROGRAM-ID. BREAK-REPORT.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT IN-F ASSIGN TO "sales_cb.txt"
                ORGANIZATION IS LINE SEQUENTIAL.
           SELECT OUT-F ASSIGN TO "break_report.txt"
                ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD IN-F.
       01 IN-REC.
         03 IN-KBN         PIC X(01).
         03 IN-ITEM-NAME   PIC X(06).
         03 IN-AMOUNT      PIC 9(06).

       FD OUT-F.
       01 OUT-REC          PIC X(40).

       WORKING-STORAGE SECTION.
       01 EOF-FLG          PIC 9(01) VALUE 0.
      * --- キー保持用変数
       01 OLD-KBN          PIC X(01) VALUE SPACES.
      * --- 集計用変数
       01 SUB-TOTAL        PIC 9(09) VALUE 0.
       01 GRAND-TOTAL      PIC 9(09) VALUE 0.

      * --- 明細行
       01 DETAIL-REC.
         03 OUT-KBN        PIC X(04).
         03 OUT-ITEM       PIC X(06).
         03 FILLER         PIC X(03) VALUE " : ".
         03 OUT-PRICE      PIC ZZZ,ZZ9.

      * --- 小計・合計行
       01 SUB-TOTAL-REC.
         03 LBL-TEXT       PIC X(12). 
         03 FILLER         PIC X(03) VALUE " : ".
         03 OUT-SUB-TOT    PIC ZZZ,ZZZ,ZZ9.

       PROCEDURE DIVISION.
       MAIN-RTN.
           OPEN INPUT IN-F OUTPUT OUT-F.

           PERFORM READ-RTN.       *> 1件目のREAD
           IF EOF-FLG = 0 THEN
             MOVE IN-KBN TO OLD-KBN
           END-IF.

           PERFORM UNTIL EOF-FLG = 1
             IF IN-KBN NOT = OLD-KBN THEN
               PERFORM SUB-TOTAL-RTN   *> コントロールブレイク時の小計出力
             END-IF

      *      明細行編集＆出力
             MOVE IN-KBN       TO OUT-KBN
             MOVE IN-ITEM-NAME TO OUT-ITEM
             MOVE IN-AMOUNT    TO OUT-PRICE
             WRITE OUT-REC FROM DETAIL-REC

             ADD IN-AMOUNT     TO SUB-TOTAL       *> 小計加算
             ADD IN-AMOUNT     TO GRAND-TOTAL     *> 総計加算

             PERFORM READ-RTN
           END-PERFORM.

      *    全件READ後の小計出力
           PERFORM SUB-TOTAL-RTN.
           
      *    総合計出力
           MOVE "GRAND-TOTAL"  TO LBL-TEXT.
           MOVE GRAND-TOTAL    TO OUT-SUB-TOT.
           WRITE OUT-REC FROM SUB-TOTAL-REC.

           CLOSE IN-F OUT-F.
           DISPLAY "BREAK REPORT GENERATED.".
           STOP RUN.

       SUB-TOTAL-RTN.
      *    コントロールブレイク処理
           MOVE "  ** SUB-TOT" TO LBL-TEXT.
           MOVE SUB-TOTAL      TO OUT-SUB-TOT.
           WRITE OUT-REC FROM SUB-TOTAL-REC.

           MOVE ALL "-"        TO OUT-REC.
           WRITE OUT-REC.

           MOVE 0              TO SUB-TOTAL.
           MOVE IN-KBN         TO OLD-KBN.
           
       READ-RTN.
           READ IN-F
             AT END MOVE 1 TO EOF-FLG
           END-READ. 
             