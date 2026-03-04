       IDENTIFICATION DIVISION.
       PROGRAM-ID.loop.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 I PIC 9(2).
       01 CNT PIC 9(2).
       PROCEDURE DIVISION.
           MOVE 0 TO I
           MOVE 0 TO CNT
           PERFORM UNTIL I >= 10
               ADD 1 TO I
               ADD I TO CNT
               DISPLAY "I=" I ", CNT=" CNT
           END-PERFORM.
           DISPLAY "CNT=" CNT
           STOP RUN.
            