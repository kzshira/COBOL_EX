      * 構造化COBOL版：SECTION・段落分割・EXIT PARAGRAPH・明示的スコープ終端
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
      * ============================================================
      * メイン制御（トップダウンで段落を呼び出すのみ）
      * ============================================================
       MAIN-SECTION SECTION.
           PERFORM 100-INIT
           PERFORM 200-WRITE-HEADER
           PERFORM 300-PROCESS-DETAIL
           PERFORM 400-WRITE-FOOTER
           PERFORM 500-TERMINATE
           STOP RUN
           .

      * ------------------------------------------------------------
      * 100-INIT : ファイルオープン
      * ------------------------------------------------------------
       100-INIT.
           OPEN INPUT IN-F OUTPUT OUT-F
           EXIT PARAGRAPH
           .

      * ------------------------------------------------------------
      * 200-WRITE-HEADER : ヘッダー・区切り行の書き出し
      * ------------------------------------------------------------
       200-WRITE-HEADER.
           WRITE OUT-REC FROM HEADER-REC
           MOVE ALL "-" TO OUT-REC
           WRITE OUT-REC
           EXIT PARAGRAPH
           .

      * ------------------------------------------------------------
      * 300-PROCESS-DETAIL : 明細の読み込み・集計・書き出し
      * ------------------------------------------------------------
       300-PROCESS-DETAIL.
           PERFORM 310-READ-RECORD
           PERFORM UNTIL EOF-FLG = 1
               PERFORM 320-WRITE-DETAIL
               ADD IN-AMOUNT TO TOTAL-AMOUNT
               PERFORM 310-READ-RECORD
           END-PERFORM
           EXIT PARAGRAPH
           .

       310-READ-RECORD.
           READ IN-F
               AT END
                   MOVE 1 TO EOF-FLG
               END-READ
           EXIT PARAGRAPH
           .

       320-WRITE-DETAIL.
           MOVE IN-ITEM-NAME TO OUT-ITEM-NAME
           MOVE IN-AMOUNT    TO OUT-AMOUNT
           WRITE OUT-REC FROM DETAIL-REC
           EXIT PARAGRAPH
           .

      * ------------------------------------------------------------
      * 400-WRITE-FOOTER : フッター・合計行の書き出し
      * ------------------------------------------------------------
       400-WRITE-FOOTER.
           WRITE OUT-REC FROM FOOTER-REC
           MOVE TOTAL-AMOUNT TO OUT-TOTAL
           WRITE OUT-REC FROM TOTAL-REC
           EXIT PARAGRAPH
           .

      * ------------------------------------------------------------
      * 500-TERMINATE : ファイルクローズ・メッセージ表示
      * ------------------------------------------------------------
       500-TERMINATE.
           CLOSE IN-F OUT-F
           DISPLAY "REPORT GENERATED: report.txt"
           EXIT PARAGRAPH
           .

       END PROGRAM REPORT-GEN.
