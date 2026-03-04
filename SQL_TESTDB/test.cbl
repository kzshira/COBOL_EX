       IDENTIFICATION DIVISION.
       PROGRAM-ID. TESTSQL.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-NAME        PIC X(50).
       01  WS-ID          PIC 9(4) VALUE 1.

       PROCEDURE DIVISION.

           EXEC SQL
               CONNECT "DSN=SQLServerDSN;UID=sa;PWD=pass"
           END-EXEC

           EXEC SQL
               SELECT Name
                 INTO :WS-NAME
                 FROM Customers
                WHERE CustomerID = :WS-ID
           END-EXEC

           DISPLAY "NAME = " WS-NAME

           EXEC SQL
               DISCONNECT
           END-EXEC.

           STOP RUN.
           