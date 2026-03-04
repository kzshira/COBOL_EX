      * 教育ポイント
      *   ファイルの入力
      *   

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SAMPLE-EDU.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMP-FILE
               ASSIGN TO "emp.dat"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  EMP-FILE.
       01  EMP-REC.
           05  EMP-ID        PIC X(5).
           05  EMP-NAME      PIC X(20).
           05  EMP-AGE       PIC 99.
           05  EMP-SALARY    PIC 9(7).

       WORKING-STORAGE SECTION.
       01  WS-EOF-FLAG        PIC X      VALUE "N".

       01  WS-EMP-COUNT      PIC 9(5)    VALUE 0.
       01  WS-TOTAL-SALARY   PIC 9(9)    VALUE 0.
       01  WS-AVERAGE        PIC 9(7)V99 VALUE 0.

       01  WS-DATE.
           05  WS-YYYY       PIC 9(4).
           05  WS-MM         PIC 9(2).
           05  WS-DD         PIC 9(2).

       01  WS-MSG            PIC X(20).
       01  WS-SPACE-COUNT    PIC 9(3).

       PROCEDURE DIVISION.
       MAIN-START.

           DISPLAY "=== 教育用 COBOL サンプル 開始 ==="

           ACCEPT WS-DATE FROM DATE YYYYMMDD
           DISPLAY "処理日: "
                   WS-YYYY "/" WS-MM "/" WS-DD

           OPEN INPUT EMP-FILE

           PERFORM UNTIL WS-EOF-FLAG = "Y"
               READ EMP-FILE
                   AT END
                       MOVE "Y" TO WS-EOF-FLAG
                   NOT AT END
                       PERFORM PROCESS-EMP
               END-READ
           END-PERFORM

           CLOSE EMP-FILE

           IF WS-EMP-COUNT > 0
               COMPUTE WS-AVERAGE =
                   WS-TOTAL-SALARY / WS-EMP-COUNT
           END-IF

           DISPLAY "人数: " WS-EMP-COUNT
           DISPLAY "給与合計: " WS-TOTAL-SALARY
           DISPLAY "平均給与: " WS-AVERAGE

           DISPLAY "=== 処理終了 ==="
           STOP RUN.

       PROCESS-EMP.

           ADD 1 TO WS-EMP-COUNT
           ADD EMP-SALARY TO WS-TOTAL-SALARY
        *>    DISPLAY "加算する給与：" EMP-SALARY
        *>    DISPLAY "給与途中合計：" WS-TOTAL-SALARY

           EVALUATE TRUE
               WHEN EMP-AGE < 30
                   MOVE "若手社員" TO WS-MSG
               WHEN EMP-AGE < 50
                   MOVE "中堅社員" TO WS-MSG
               WHEN OTHER
                   MOVE "ベテラン社員" TO WS-MSG
           END-EVALUATE

           MOVE 0 TO WS-SPACE-COUNT
           INSPECT EMP-NAME
               TALLYING WS-SPACE-COUNT FOR ALL SPACE

           DISPLAY
               "ID=" EMP-ID
               " NAME=" EMP-NAME
               " 給与=" EMP-SALARY
               " (" FUNCTION TRIM(WS-MSG) ")"
               " SPACE=" WS-SPACE-COUNT

           EXIT.
       END PROGRAM SAMPLE-EDU.
