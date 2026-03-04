      * 課題内容： 1から10までカウントアップし、3の倍数の時は「Fizz」、
      * それ以外は数字を表示してください。
       IDENTIFICATION DIVISION.
       PROGRAM-ID. EX02.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  CNT         PIC 9(02) VALUE 1.
       01  REM         PIC 9(01) VALUE 0.
       01  QUOT        PIC 9(02) VALUE 0.

       PROCEDURE DIVISION.
       MAIN-RTN.
      * VARYINGを使って1から10まで繰り返す
           PERFORM VARYING CNT FROM 1 BY 1 UNTIL CNT > 10
               DIVIDE CNT BY 3 GIVING QUOT REMAINDER REM
               
               EVALUATE REM
                   WHEN 0
                       DISPLAY "Fizz"
                   WHEN OTHER
                       DISPLAY CNT
               END-EVALUATE
           END-PERFORM.
           
           STOP RUN.
