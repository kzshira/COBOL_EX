      * 構造化COBOL版：コントロールブレイク付き集計レポート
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
       FD  IN-F.
       01  IN-REC.
           03 IN-KBN         PIC X(01).
           03 IN-ITEM-NAME   PIC X(06).
           03 IN-AMOUNT      PIC 9(06).

       FD  OUT-F.
       01  OUT-REC          PIC X(40).

       WORKING-STORAGE SECTION.
       01  EOF-FLG          PIC 9(01) VALUE 0.
      * --- キー保持用変数
       01  OLD-KBN          PIC X(01) VALUE SPACES.
      * --- 集計用変数
       01  SUB-TOTAL        PIC 9(09) VALUE 0.
       01  GRAND-TOTAL      PIC 9(09) VALUE 0.

      * --- 明細行
       01  DETAIL-REC.
           03 OUT-KBN       PIC X(04).
           03 OUT-ITEM      PIC X(06).
           03 FILLER        PIC X(03) VALUE " : ".
           03 OUT-PRICE     PIC ZZZ,ZZ9.

      * --- 小計・合計行
       01  SUB-TOTAL-REC.
           03 LBL-TEXT      PIC X(12).
           03 FILLER        PIC X(03) VALUE " : ".
           03 OUT-SUB-TOT   PIC ZZZ,ZZZ,ZZ9.

       PROCEDURE DIVISION.
       MAIN-SECTION SECTION.
      *========================================================
      * メイン制御（トップダウンに段落を呼び出すだけ）
      *========================================================
           PERFORM 100-INIT
           PERFORM 200-PROCESS-LOOP
           PERFORM 300-FINALIZE
           STOP RUN
           .

      *-------------------------------------------------------
      * 100-INIT : ファイルオープン＆1件目READ・キー初期化
      *-------------------------------------------------------
       100-INIT.
           OPEN INPUT  IN-F
                OUTPUT OUT-F

           PERFORM 400-READ-RECORD

           IF EOF-FLG = 0
              MOVE IN-KBN TO OLD-KBN
           END-IF

           EXIT PARAGRAPH
           .

      *-------------------------------------------------------
      * 200-PROCESS-LOOP : 明細ループ（ブレイク判定→明細出力→集計→READ）
      *-------------------------------------------------------
       200-PROCESS-LOOP.
           PERFORM UNTIL EOF-FLG = 1
              PERFORM 210-CHECK-BREAK
              PERFORM 220-WRITE-DETAIL
              PERFORM 230-ACCUMULATE
              PERFORM 240-READ-NEXT
           END-PERFORM

           EXIT PARAGRAPH
           .

      * ブレイク判定（キーが変わったら小計出力）
       210-CHECK-BREAK.
           IF IN-KBN NOT = OLD-KBN
              PERFORM 250-WRITE-SUBTOTAL
           END-IF
           EXIT PARAGRAPH
           .

      * 明細行の編集＆書き出し
       220-WRITE-DETAIL.
           MOVE IN-KBN       TO OUT-KBN
           MOVE IN-ITEM-NAME TO OUT-ITEM
           MOVE IN-AMOUNT    TO OUT-PRICE
           WRITE OUT-REC FROM DETAIL-REC
           EXIT PARAGRAPH
           .

      * 小計・総計への加算
       230-ACCUMULATE.
           ADD IN-AMOUNT TO SUB-TOTAL
           ADD IN-AMOUNT TO GRAND-TOTAL
           EXIT PARAGRAPH
           .

      * 次レコード読み込み
       240-READ-NEXT.
           PERFORM 400-READ-RECORD
           EXIT PARAGRAPH
           .

      * コントロールブレイク時の小計出力
       250-WRITE-SUBTOTAL.
           MOVE "  ** SUB-TOT" TO LBL-TEXT
           MOVE SUB-TOTAL      TO OUT-SUB-TOT
           WRITE OUT-REC FROM SUB-TOTAL-REC

           MOVE ALL "-"        TO OUT-REC
           WRITE OUT-REC

           MOVE 0              TO SUB-TOTAL
           MOVE IN-KBN         TO OLD-KBN

           EXIT PARAGRAPH
           .

      *-------------------------------------------------------
      * 300-FINALIZE : 最終小計＋総合計＋クローズ
      *-------------------------------------------------------
       300-FINALIZE.
      * 全件READ後の小計出力
           PERFORM 250-WRITE-SUBTOTAL

      * 総合計出力
           MOVE "GRAND-TOTAL" TO LBL-TEXT
           MOVE GRAND-TOTAL   TO OUT-SUB-TOT
           WRITE OUT-REC FROM SUB-TOTAL-REC

           CLOSE IN-F OUT-F
           DISPLAY "BREAK REPORT GENERATED."

           EXIT PARAGRAPH
           .

      *-------------------------------------------------------
      * 400-READ-RECORD : 1件READ＋EOFフラグ制御
      *-------------------------------------------------------
       400-READ-RECORD.
           READ IN-F
              AT END
                 MOVE 1 TO EOF-FLG
           END-READ
           EXIT PARAGRAPH
           .

       END PROGRAM BREAK-REPORT.

