       IDENTIFICATION DIVISION.
       PROGRAM-ID. FILE-READ-SAMPLE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
      * ファイルの割り当て（sales.txtとプログラム内のSALES-FILEを結びつける）
           SELECT SALES-FILE ASSIGN TO 'SALES.TXT'
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
      * ファイルのレイアウト定義
       FD  SALES-FILE.
       01  SALES-REC.
           05  IN-ITEM-NAME  PIC X(05).
           05  IN-AMOUNT     PIC 9(06).

       WORKING-STORAGE SECTION.
      * 終了判定フラグ (0: 継続, 1: 終了)
       01  EOF-FLG         PIC 9(01) VALUE 0.
       01  TOTAL-AMOUNT    PIC 9(09) VALUE 0.
       01  DISP-AMOUNT     PIC ZZZ,ZZ9.
       01  DISP-TOTAL      PIC ZZZ,ZZZ,ZZ9.

       PROCEDURE DIVISION.
       MAIN-RTN.
      * ファイルを開く
           OPEN INPUT SALES-FILE.

           DISPLAY "--- ITEM LIST ---".

      * 最初の1件を読み込む
           PERFORM READ-RTN.

      * ファイルの終端まで繰り返し処理
           PERFORM UNTIL EOF-FLG = 1
               MOVE IN-AMOUNT TO DISP-AMOUNT
               DISPLAY "ITEM: " IN-ITEM-NAME " PRICE: " DISP-AMOUNT
               
               ADD IN-AMOUNT TO TOTAL-AMOUNT
               
      * 次の1件を読み込む
               PERFORM READ-RTN
           END-PERFORM.

      * 合計を表示
           MOVE TOTAL-AMOUNT TO DISP-TOTAL.
           DISPLAY "-----------------------".
           DISPLAY "GRAND TOTAL: " DISP-TOTAL.

      * ファイルを閉じて終了
           CLOSE SALES-FILE.
           STOP RUN.

      * 読み込み用サブルーチン
       READ-RTN.
           READ SALES-FILE
               AT END
                   MOVE 1 TO EOF-FLG
           END-READ.
           