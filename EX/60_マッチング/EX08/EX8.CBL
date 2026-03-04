       IDENTIFICATION DIVISION.
       PROGRAM-ID. MATCHING-SAMPLE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
         SELECT M-FILE ASSIGN TO "master.txt"
           ORGANIZATION LINE SEQUENTIAL.
         SELECT T-FILE ASSIGN TO "trans.txt"
           ORGANIZATION LINE SEQUENTIAL.
         SELECT R-FILE ASSIGN TO "result.txt"
           ORGANIZATION LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD M-FILE.
       01 M-REC.
         03 M-ID       PIC X(03).
         03 M-NAME     PIC X(10).
       FD T-FILE.
       01 T-REC.
         03 T-ID       PIC X(03).
         03 T-QTY      PIC 9(06).
       FD R-FILE.
       01 R-REC        PIC X(40).

       WORKING-STORAGE SECTION.
       01 M-EOF        PIC 9(01) VALUE 0.
       01 T-EOF        PIC 9(01) VALUE 0.
      * 終端を判定するための上限値
       01 HIGH-ID      PIC X(03) VALUE "999".

       01 RESULT-LINE.
         03 R-ID       PIC X(03).
         03 FILLER     PIC X(02) VALUE ": ".
         03 R-NAME     PIC X(10).
         03 FILLER     PIC X(02) VALUE "  ".
         03 R-QTY      PIC ZZZ,ZZ9.

       PROCEDURE DIVISION.
       MAIN-RTN.
           OPEN INPUT M-FILE T-FILE OUTPUT R-FILE.

      *    最初の1件のREAD
           PERFORM M-READ.
           PERFORM T-READ.

      *    両方のファイルが終わるまでループ
           PERFORM UNTIL M-EOF = 1 AND T-EOF = 1
             EVALUATE TRUE
      *        キー一致
               WHEN M-ID = T-ID
                 MOVE M-ID     TO R-ID
                 MOVE M-NAME   TO R-NAME
                 MOVE T-QTY    TO R-QTY
                 WRITE R-REC FROM RESULT-LINE
                 PERFORM T-READ
      *        マスタの方が小さいので次のマスタへ
               WHEN M-ID < T-ID
                 PERFORM M-READ
      *        トランの方が小さい(トランにマッチするマスタが無い)
               WHEN M-ID > T-ID
                 MOVE T-ID     TO R-ID
                 MOVE "UNKNOWN"    TO R-NAME
                 MOVE T-QTY    TO R-QTY
                 WRITE R-REC FROM RESULT-LINE
                 PERFORM T-READ
             END-EVALUATE
           END-PERFORM.

           CLOSE M-FILE T-FILE R-FILE.
           STOP RUN.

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
