       IDENTIFICATION DIVISION.
       PROGRAM-ID. EX10_CALC.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  TAX-RATE       PIC V99 VALUE .10.

       LINKAGE SECTION.
      * 呼び出し元から渡されるデータを受け取る場所
       01  LS-QTY         PIC 9(04).
       01  LS-UNIT-PRICE  PIC 9(06).
       01  LS-AMOUNT      PIC 9(09).
       01  LS-TAX         PIC 9(09).

       PROCEDURE DIVISION USING LS-QTY LS-UNIT-PRICE LS-AMOUNT LS-TAX.
       MAIN-RTN.
      * 金額 = 数量 × 単価
           COMPUTE LS-AMOUNT = LS-QTY * LS-UNIT-PRICE.
      * 消費税 = 金額 × 10%
           COMPUTE LS-TAX = LS-AMOUNT * TAX-RATE.

      * 呼び出し元に制御を戻す（サブプログラムでは必須）
           GOBACK.
           