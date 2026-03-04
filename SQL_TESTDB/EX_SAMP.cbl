       IDENTIFICATION DIVISION.
       PROGRAM-ID. SQLSAMPLE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       EXEC SQL INCLUDE SQLCA END-EXEC.

       01  WS-PRODUCT-ID     PIC S9(9) COMP-5.
       01  WS-PRODUCT-NAME   PIC X(100).
       01  WS-DSN            PIC X(30) VALUE "MYDB".
      *01  WS-USER           PIC X(30) VALUE "sa".
      *01  WS-PASS           PIC X(30) VALUE "password".

       PROCEDURE DIVISION.

       * 接続
           EXEC SQL
               CONNECT TO :WS-DSN
      *        USER :WS-USER
      *        USING :WS-PASS
           END-EXEC.

           IF SQLCODE NOT = 0
               DISPLAY "CONNECT ERROR: " SQLCODE
               STOP RUN
           END-IF.

       * SELECT
           EXEC SQL
               SELECT PRODUCT_ID, PRODUCT_NAME
               INTO :WS-PRODUCT-ID, :WS-PRODUCT-NAME
               FROM EX_PRODUCTS
               WHERE PRODUCT_ID = 101
           END-EXEC.

           IF SQLCODE = 0
               DISPLAY "ID   : " WS-PRODUCT-ID
               DISPLAY "NAME : " WS-PRODUCT-NAME
           ELSE
               DISPLAY "NOT FOUND OR ERROR: " SQLCODE
           END-IF.

       * 切断
           EXEC SQL
               DISCONNECT CURRENT
           END-EXEC.

           STOP RUN.
