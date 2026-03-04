      * 教育用サンプル：10進数計算の正確性（COBOL版）
      * 目的：COBOLの10進数演算の正確性を示す
      * Javaの浮動小数点（2進数）との比較用

       IDENTIFICATION DIVISION.
       PROGRAM-ID. DECIMAL-ERROR-DEMO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      * テストケース1：単純な小数の加算
       01  TEST1-A         PIC 9V9 VALUE 0.1.
       01  TEST1-B         PIC 9V9 VALUE 0.2.
       01  TEST1-RESULT    PIC 9V9.
       01  TEST1-DISP      PIC 9.9.

      * テストケース2：消費税計算（税率10%）
       01  PRICE           PIC 9(05)   VALUE 12345.
       01  TAX-RATE        PIC 9V99    VALUE 0.10.
       01  TAX-AMOUNT      PIC 9(05)V99.
       01  TOTAL           PIC 9(06)V99.
       01  DISP-PRICE      PIC ZZZ,ZZ9.
       01  DISP-TAX        PIC ZZZ,ZZ9.99.
       01  DISP-TOTAL      PIC ZZZ,ZZ9.99.

      * テストケース3：繰り返し加算（誤差の蓄積チェック）
       01  LOOP-COUNT      PIC 9(04)   VALUE 0.
       01  SMALL-VALUE     PIC 9V99    VALUE 0.01.
       01  SUM-RESULT      PIC 9(06)V99 VALUE 0.
       01  DISP-SUM        PIC ZZZ,ZZ9.99.

      * テストケース4：割り切れない除算
       01  DIV-A           PIC 9(03)   VALUE 10.
       01  DIV-B           PIC 9(03)   VALUE 3.
       01  DIV-RESULT      PIC 9(03)V99.
       01  DISP-DIV        PIC ZZ9.99.

       PROCEDURE DIVISION.
       MAIN-RTN.
           DISPLAY "========================================".
           DISPLAY "COBOL: 10進数計算の正確性デモ".
           DISPLAY "========================================".
           DISPLAY " ".

      * ------------------------------------------------------------
      * テストケース1：0.1 + 0.2 = 0.3 になるか？
      * ------------------------------------------------------------
           DISPLAY "【テスト1】0.1 + 0.2 の計算".
           ADD TEST1-A TEST1-B GIVING TEST1-RESULT
           MOVE TEST1-RESULT TO TEST1-DISP
           DISPLAY "結果: " TEST1-DISP.
           IF TEST1-RESULT = 0.3
               DISPLAY "=> 正確に 0.3 です"
           ELSE
               DISPLAY "=> 誤差があります"
           END-IF
           DISPLAY " ".

      * ------------------------------------------------------------
      * テストケース2：消費税計算
      * ------------------------------------------------------------
           DISPLAY "【テスト2】消費税計算（税率10%）".
           MOVE PRICE TO DISP-PRICE
           DISPLAY "商品価格: " DISP-PRICE " 円".
           
           COMPUTE TAX-AMOUNT ROUNDED = PRICE * TAX-RATE
           MOVE TAX-AMOUNT TO DISP-TAX
           DISPLAY "消費税額: " DISP-TAX " 円".
           
           COMPUTE TOTAL = PRICE + TAX-AMOUNT
           MOVE TOTAL TO DISP-TOTAL
           DISPLAY "合計金額: " DISP-TOTAL " 円".
           DISPLAY " ".

      * ------------------------------------------------------------
      * テストケース3：0.01を100回加算 = 1.00 になるか？
      * ------------------------------------------------------------
           DISPLAY "【テスト3】0.01 を 100回加算".
           MOVE 0 TO SUM-RESULT
           PERFORM VARYING LOOP-COUNT FROM 1 BY 1 
               UNTIL LOOP-COUNT > 100
               ADD SMALL-VALUE TO SUM-RESULT
           END-PERFORM
           
           MOVE SUM-RESULT TO DISP-SUM
           DISPLAY "結果: " DISP-SUM.
           IF SUM-RESULT = 1.00
               DISPLAY "=> 正確に 1.00 です"
           ELSE
               DISPLAY "=> 誤差があります"
           END-IF
           DISPLAY " ".

      * ------------------------------------------------------------
      * テストケース4：10 ÷ 3 = 3.33 (小数2桁に丸める)
      * ------------------------------------------------------------
           DISPLAY "【テスト4】10 ÷ 3 の計算".
           COMPUTE DIV-RESULT ROUNDED = DIV-A / DIV-B
           MOVE DIV-RESULT TO DISP-DIV
           DISPLAY "結果: " DISP-DIV.
           DISPLAY " ".

           DISPLAY "========================================".
           DISPLAY "COBOLは10進数演算のため誤差なし".
           DISPLAY "========================================".
           STOP RUN.
