       IDENTIFICATION DIVISION.
       PROGRAM-ID. FILE-WRITE-SAMPLE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
      * 入力ファイルの定義
           SELECT IN-FILE  ASSIGN TO "SALES.TXT"
               ORGANIZATION IS LINE SEQUENTIAL.
      * 出力ファイルの定義
           SELECT OUT-FILE ASSIGN TO "OUTPUT.TXT"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
      * 入力ファイルレイアウト
       FD  IN-FILE.
       01  IN-REC.
           05  IN-ITEM-NAME  PIC X(05).
           05  IN-AMOUNT     PIC 9(06).

      * 出力ファイルレイアウト
       FD  OUT-FILE.
       01  OUT-REC.
           05  OUT-ITEM-NAME  PIC X(05).
           05  OUT-AMOUNT     PIC 9(06).

       WORKING-STORAGE SECTION.
       01  EOF-FLG         PIC 9(01) VALUE 0.
       01  TOTAL-AMOUNT    PIC 9(09) VALUE 0.
       01  DISP-TOTAL      PIC ZZZ,ZZZ,ZZ9.

       PROCEDURE DIVISION.
       MAIN-RTN.
      * 1. ファイルをオープン (入力はINPUT, 出力はOUTPUT)
           OPEN INPUT  IN-FILE
                OUTPUT OUT-FILE.

      * 2. 最初の1件を読み込む
           PERFORM READ-RTN.

      * 3. ループ処理
           PERFORM UNTIL EOF-FLG = 1
      * 入力から出力へデータを移送して書き出す
               MOVE IN-ITEM-NAME TO OUT-ITEM-NAME
               MOVE IN-AMOUNT    TO OUT-AMOUNT
               WRITE OUT-REC
               
      * 集計処理
               ADD IN-AMOUNT TO TOTAL-AMOUNT
               
      * 次の1件を読み込む
               PERFORM READ-RTN
           END-PERFORM.

      * 4. 結果表示
           MOVE TOTAL-AMOUNT TO DISP-TOTAL.
           DISPLAY "FILE COPY FINISHED.".
           DISPLAY "TOTAL AMOUNT RECORDED: " DISP-TOTAL.
           DISPLAY "漢字表示の確認".

      * 5. ファイルを閉じる
           CLOSE IN-FILE
                 OUT-FILE.
           STOP RUN.

      * 読み込み用サブルーチン
       READ-RTN.
           READ IN-FILE
               AT END
                   MOVE 1 TO EOF-FLG
           END-READ.
           