      * 課題内容： 商品単価（1,200円）と数量（3個）を定義し、
      * 消費税（10%）を含めた合計金額を算出。結果を「1,234」のように
      * カンマ編集して表示してください。
       IDENTIFICATION DIVISION.
       PROGRAM-ID. EX01.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      * 計算用変数
       01  PRICE       PIC 9(07) VALUE 1200.
       01  QUANTITY    PIC 9(03) VALUE 3.
       01  TAX-RATE    PIC V99   VALUE .10.
       01  WK-TOTAL    PIC 9(09) VALUE 0.
      * 表示用変数（編集記号：カンマ区切り）
       01  DISP-TOTAL  PIC ZZZ,ZZZ,ZZ9.

       PROCEDURE DIVISION.
       MAIN-RTN.
      * 1. 税抜き合計を計算
           MULTIPLY PRICE BY QUANTITY GIVING WK-TOTAL.
      * 2. 消費税を加算 (1.10を掛ける)
           COMPUTE WK-TOTAL = WK-TOTAL * (1 + TAX-RATE).
      * 3. 編集用変数に代入（ここでカンマが付与される）
           MOVE WK-TOTAL TO DISP-TOTAL.
           
           DISPLAY "TOTAL AMOUNT: " DISP-TOTAL " YEN".
           STOP RUN.
