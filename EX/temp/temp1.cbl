       IDENTIFICATION DIVISION.
       PROGRAM-ID. SIMPLE-CALC.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WK-NUM          PIC 9(10).
      * 合計値
       01 TOTAL-SUM       PIC 9(12) VALUE 0.

       PROCEDURE DIVISION.
       MAIN-LOGIC.
      
           MOVE  1  TO WK-NUM
           EVALUATE WK-NUM
               WHEN 1
               WHEN 2
                 DISPLAY "WK-NUM=2"
           END-EVALUATE

           STOP RUN.
