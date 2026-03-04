       IDENTIFICATION DIVISION.
       PROGRAM-ID. CALC.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  A       PIC 9(03) VALUE 100.
       01  B       PIC 9(03) VALUE 020.
       01  C       PIC 9(03) VALUE 010.
       01  ANS     PIC S9(05) VALUE 0.
       01  REM     PIC 9(03) VALUE 0.

       PROCEDURE DIVISION.
       MAIN-RTN.
      *--------------------------------------------------------------*
      * 1. ADD (加算) の全パターン
      *--------------------------------------------------------------*
           MOVE 100 TO A. MOVE 20 TO B. MOVE 0 TO ANS.
      * 直接加算 (B = B + A)
           ADD A TO B.
           DISPLAY "ADD A TO B            -> B = " B.

           MOVE 100 TO A. MOVE 20 TO B. MOVE 10 TO C.
      * 複数一括加算 (B = B + A + C)
           ADD A C TO B.
           DISPLAY "ADD A C TO B          -> B = " B.

           MOVE 100 TO A. MOVE 20 TO B.
      * GIVING句 (ANS = A + B) ※元の変数は変わらない
           ADD A TO B GIVING ANS.
           DISPLAY "ADD A TO B GIVING ANS -> ANS = " ANS.

      *--------------------------------------------------------------*
      * 2. SUBTRACT (減算) の全パターン
      *--------------------------------------------------------------*
           MOVE 100 TO A. MOVE 20 TO B.
      * 直接減算 (A = A - B)
           SUBTRACT B FROM A.
           DISPLAY "SUBTRACT B FROM A     -> A = " A.

           MOVE 100 TO A. MOVE 20 TO B. MOVE 10 TO C.
      * 複数一括減算 (A = A - B - C)
           SUBTRACT B C FROM A.
           DISPLAY "SUBTRACT B C FROM A   -> A = " A.

           MOVE 100 TO A. MOVE 20 TO B.
      * GIVING句 (ANS = A - B)
           SUBTRACT B FROM A GIVING ANS.
           DISPLAY "SUBTRACT B FROM A GIV -> ANS = " ANS.

      *--------------------------------------------------------------*
      * 3. MULTIPLY (乗算) の全パターン
      *--------------------------------------------------------------*
           MOVE 100 TO A. MOVE 20 TO B.
      * 直接乗算 (B = B * A)
           MULTIPLY A BY B.
           DISPLAY "MULTIPLY A BY B       -> B = " B.

           MOVE 100 TO A. MOVE 20 TO B.
      * GIVING句 (ANS = A * B)
           MULTIPLY A BY B GIVING ANS.
           DISPLAY "MULTIPLY A BY B GIVING -> ANS = " ANS.

      *--------------------------------------------------------------*
      * 4. DIVIDE (除算) の全パターン
      *--------------------------------------------------------------*
           MOVE 100 TO A. MOVE 20 TO B.
      * INTO直接 (B = B / A)
           DIVIDE A INTO B.
           DISPLAY "DIVIDE A INTO B       -> B = " B.

           MOVE 100 TO A. MOVE 20 TO B.
      * INTO GIVING (ANS = B / A)
           DIVIDE A INTO B GIVING ANS.
           DISPLAY "DIVIDE A INTO B GIV   -> ANS = " ANS.

           MOVE 100 TO A. MOVE 20 TO B.
      * BY GIVING (ANS = A / B) ※BYを使うときはGIVINGが必須
           DIVIDE A BY B GIVING ANS.
           DISPLAY "DIVIDE A BY B GIVING  -> ANS = " ANS.

           MOVE 100 TO A. MOVE 30 TO B.
      * 余り (REMAINDER)
           DIVIDE A BY B GIVING ANS REMAINDER REM.
           DISPLAY "DIVIDE A BY B GIV REM -> ANS = " ANS " REM = " REM.

      *--------------------------------------------------------------*
      * 5. COMPUTE (算術式) とオプション
      *--------------------------------------------------------------*
           MOVE 100 TO A. MOVE 20 TO B.
      * 複雑な計算
           COMPUTE ANS = (A + B) * 2 / 5.
           DISPLAY "COMPUTE (A+B)*2/5     -> ANS = " ANS.

      * 四捨五入 (ROUNDED)
           DIVIDE 10 BY 3 GIVING ANS ROUNDED.
           DISPLAY "DIVIDE ROUNDED (10/3) -> ANS = " ANS.

      * 桁溢れ処理 (ON SIZE ERROR)
           ADD 99999 TO A GIVING ANS
               ON SIZE ERROR
                   DISPLAY "ON SIZE ERROR DETECTED"
           END-ADD.

           STOP RUN.
