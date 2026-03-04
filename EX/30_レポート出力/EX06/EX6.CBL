       IDENTIFICATION DIVISION.
       PROGRAM-ID. REPORT-GEN.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT IN-F  ASSIGN TO "SALES.TXT"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT OUT-F ASSIGN TO "REPORT.TXT"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  IN-F.
       01  IN-REC.
           05  IN-ITEM-NAME  PIC X(05).
           05  IN-AMOUNT     PIC 9(06).

       FD  OUT-F.
       01  OUT-REC           PIC X(30).

       WORKING-STORAGE SECTION.
       01  EOF-FLG           PIC 9(01) VALUE 0.
       01  TOTAL-AMOUNT      PIC 9(09) VALUE 0.

      * --- 出力レイアウトの定義 ---
       01  HEADER-REC.
           05  FILLER        PIC X(10) VALUE "ITEM  NAME".
           05  FILLER        PIC X(05) VALUE SPACES.
           05  FILLER        PIC X(10) VALUE "PRICE".

       01  DETAIL-REC.
           05  OUT-ITEM-NAME PIC X(05).
           05  FILLER        PIC X(05) VALUE " --- ".
           05  OUT-AMOUNT    PIC ZZZ,ZZ9.
           05  FILLER        PIC X(04) VALUE " YEN".

       01  FOOTER-REC.
           05  FILLER        PIC X(10) VALUE "**********".
       01  TOTAL-REC.
           05  FILLER        PIC X(10) VALUE "TOTAL:    ".
           05  OUT-TOTAL     PIC ZZ,ZZZ,ZZ9.
           05  FILLER        PIC X(04) VALUE " YEN".

       PROCEDURE DIVISION.
       MAIN-RTN.
           OPEN INPUT IN-F OUTPUT OUT-F.

      * 1. ヘッダーの書き出し
           WRITE OUT-REC FROM HEADER-REC.
           MOVE ALL "-" TO OUT-REC.
           WRITE OUT-REC.

      * 2. 明細の処理
           PERFORM READ-RTN.
           PERFORM UNTIL EOF-FLG = 1
               MOVE IN-ITEM-NAME TO OUT-ITEM-NAME
               MOVE IN-AMOUNT    TO OUT-AMOUNT
               
      * FROM句を使って、定義したレイアウトで書き出す
               WRITE OUT-REC FROM DETAIL-REC
               
               ADD IN-AMOUNT TO TOTAL-AMOUNT
               PERFORM READ-RTN
           END-PERFORM.

      * 3. フッター（合計）の書き出し
           WRITE OUT-REC FROM FOOTER-REC.
           MOVE TOTAL-AMOUNT TO OUT-TOTAL.
           WRITE OUT-REC FROM TOTAL-REC.

           CLOSE IN-F OUT-F.
           DISPLAY "REPORT GENERATED: report.txt".
           STOP RUN.

       READ-RTN.
           READ IN-F AT END MOVE 1 TO EOF-FLG END-READ.
