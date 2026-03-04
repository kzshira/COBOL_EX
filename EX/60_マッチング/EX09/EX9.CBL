      * マスタ参照：商品コードから商品名を取得（マッチング処理）
      * 在庫更新；マスタの在庫数から売り上げの数量を減算する
      * レポート作成：カテゴリごとに売り上げの小計を出力する
      *                            （コントロールブレイク）
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MINI-SYSTEM.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
         SELECT M-FILE ASSIGN TO "master9.txt"
           ORGANIZATION LINE SEQUENTIAL.
         SELECT T-FILE ASSIGN TO "trans9.txt"
           ORGANIZATION LINE SEQUENTIAL.
         SELECT R-FILE ASSIGN TO "report9.txt"
           ORGANIZATION LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD M-FILE.
       01 M-REC.
         03 M-ID       PIC X(03).
         03 M-NAME     PIC X(10).
         03 M-CAT      PIC X(01).  *> カテゴリ
         03 M-STK      PIC 9(04).  *> 在庫数
       FD T-FILE.
       01 T-REC.
         03 T-ID       PIC X(03).
         03 T-QTY      PIC 9(04).
       FD R-FILE.
       01 R-REC        PIC X(50).

       WORKING-STORAGE SECTION.
       01 FLAGS.
         03 M-EOF      PIC 9(01) VALUE 0.
         03 T-EOF      PIC 9(01) VALUE 0.
       01 KEYS.
         03 OLD-CAT    PIC X(01) VALUE SPACE.
         03 HIGH-ID    PIC X(03) VALUE "999".
       01 TOTALS.
         03 CAT-TOTAL  PIC 9(09) VALUE 0.
         03 DISP-TOT   PIC ZZZ,ZZZ,ZZ9.
       01 PRINT-LINE.
         03 R-NAME     PIC X(10).
         03 FILLER     PIC X(05) VALUE " QTY:".
         03 R-QTY      PIC ZZ9.
         03 FILLER     PIC X(05) VALUE " STK:".
         03 R-STK      PIC Z,ZZ9.

       PROCEDURE DIVISION.
       MAIN-RTN.
           OPEN INPUT M-FILE T-FILE OUTPUT R-FILE.
           PERFORM M-READ.
           PERFORM T-READ.

           IF M-EOF = 0 THEN MOVE M-CAT TO OLD-CAT.

           PERFORM UNTIL M-EOF = 1 AND T-EOF = 1
             EVALUATE TRUE
               WHEN M-ID = T-ID *> キー一致
                 IF M-CAT NOT = OLD-CAT THEN  *> カテゴリブレイク
                   PERFORM CAT-BREAK-RTN
                 END-IF
                 *> 出力編集
                 MOVE M-NAME   TO R-NAME
                 MOVE T-QTY    TO R-QTY
                 SUBTRACT T-QTY FROM M-STK  *> 在庫数更新
                 MOVE M-STK    TO R-STK
                 WRITE R-REC FROM PRINT-LINE

                 ADD T-QTY     TO CAT-TOTAL
                 PERFORM T-READ
               WHEN M-ID < T-ID *> トランキーがマスタキー超えた
                 PERFORM M-READ
               WHEN M-ID > T-ID *> トランキーがマスタキーにない
                 DISPLAY "ERROR: NO MASTER FOR ID " T-ID
                 PERFORM T-READ
             END-EVALUATE
           END-PERFORM.
           *> トラン読み終えた後の処理
           PERFORM CAT-BREAK-RTN.
           CLOSE M-FILE T-FILE R-FILE
           STOP RUN.

       CAT-BREAK-RTN.
           MOVE CAT-TOTAL  TO DISP-TOT.
           MOVE ALL "="    TO R-REC.
           WRITE R-REC.
           MOVE SPACE      TO R-REC.
           STRING "CAT[" OLD-CAT "] TOTAL QTY:" DISP-TOT
             DELIMITED BY SIZE INTO R-REC.
           WRITE R-REC.
           MOVE 0          TO CAT-TOTAL.
           IF M-EOF = 0 THEN MOVE M-CAT TO OLD-CAT.

       M-READ.
           READ M-FILE AT END
             MOVE 1        TO M-EOF
             MOVE HIGH-ID  TO M-ID
           END-READ.

       T-READ.
           READ T-FILE AT END
             MOVE 1        TO T-EOF
             MOVE HIGH-ID  TO T-ID
           END-READ.
