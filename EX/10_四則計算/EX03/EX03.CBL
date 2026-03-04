      * 教育用サンプル：四則計算（全命令を使用）
      * 目的：
      *   - ADD / SUBTRACT / MULTIPLY / DIVIDE / COMPUTE をすべて使う
      *   - GIVING / REMAINDER / ROUNDED / 編集（カンマ編集）も確認する
      *
      * 期待される学習ポイント：
      *   - 算術命令の書き方の違い
      *   - 結果の格納先（GIVING）と上書きの違い
      *   - 余り（REMAINDER）の扱い
      *   - 表示用編集項目（PIC ZZZ,ZZZ,ZZ9 など）

       IDENTIFICATION DIVISION.
       PROGRAM-ID. EX03-ARITH.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      * 入力値（固定値：必要ならここを変えて実験）
       01  WS-A            PIC 9(07) VALUE 1200.
       01  WS-B            PIC 9(07) VALUE 350.

      * 結果（計算用）
       01  WS-RES          PIC 9(09)V99 VALUE 0.
       01  WS-RES-INT      PIC 9(09)    VALUE 0.
       01  WS-QUOT         PIC 9(09)    VALUE 0.
       01  WS-REM          PIC 9(09)    VALUE 0.

      * 表示用（編集項目）
       01  DISP-A          PIC ZZZ,ZZZ,ZZ9.
       01  DISP-B          PIC ZZZ,ZZZ,ZZ9.
       01  DISP-INT        PIC ZZZ,ZZZ,ZZ9.
       01  DISP-RES        PIC ZZZ,ZZZ,ZZ9.99.

       PROCEDURE DIVISION.
       MAIN-RTN.
           DISPLAY "=== EX03 四則計算（教育用）開始 ===".

           MOVE WS-A TO DISP-A
           MOVE WS-B TO DISP-B
           DISPLAY "A=" DISP-A "  B=" DISP-B.

      * ------------------------------------------------------------
      * ADD：A + B
      *   例）ADD B TO A        -> Aが上書きされる
      *   例）ADD A B GIVING X  -> A+B を X に格納
      * 今回は GIVING を使用し、入力値を保持する
      * ------------------------------------------------------------
           MOVE 0 TO WS-RES-INT
           ADD WS-A WS-B GIVING WS-RES-INT
           MOVE WS-RES-INT TO DISP-INT
           DISPLAY "[ADD]        A + B = " DISP-INT.

      * ------------------------------------------------------------
      * SUBTRACT：A - B
      *   例）SUBTRACT B FROM A -> Aが上書きされる
      *   例）SUBTRACT B FROM A GIVING X -> A-B を X に格納
      * ------------------------------------------------------------
           MOVE 0 TO WS-RES-INT
           SUBTRACT WS-B FROM WS-A GIVING WS-RES-INT
           MOVE WS-RES-INT TO DISP-INT
           DISPLAY "[SUBTRACT]   A - B = " DISP-INT.

      * ------------------------------------------------------------
      * MULTIPLY：A * B
      *   例）MULTIPLY A BY B        -> B が上書き（処理系により注意）
      *   例）MULTIPLY A BY B GIVING X -> A*B を X に格納
      * ------------------------------------------------------------
           MOVE 0 TO WS-RES-INT
           MULTIPLY WS-A BY WS-B GIVING WS-RES-INT
           MOVE WS-RES-INT TO DISP-INT
           DISPLAY "[MULTIPLY]   A * B = " DISP-INT.

      * ------------------------------------------------------------
      * DIVIDE：A / B
      *   - 商を GIVING へ、余りを REMAINDER へ
      * ------------------------------------------------------------
           MOVE 0 TO WS-QUOT
           MOVE 0 TO WS-REM
           DIVIDE WS-A BY WS-B
               GIVING WS-QUOT
               REMAINDER WS-REM
           END-DIVIDE
           MOVE WS-QUOT TO DISP-INT
           DISPLAY "[DIVIDE]     A / B (QUOT) = " DISP-INT
           MOVE WS-REM TO DISP-INT
           DISPLAY "[DIVIDE]     A / B (REM ) = " DISP-INT.

      * ------------------------------------------------------------
      * COMPUTE：式でまとめて計算（小数も扱う）
      * 例）(A + B) * 1.10 を小数2桁で保持
      * ------------------------------------------------------------
           MOVE 0 TO WS-RES
           COMPUTE WS-RES ROUNDED = (WS-A + WS-B) * 1.10
           MOVE WS-RES TO DISP-RES
           DISPLAY "[COMPUTE]    (A+B)*1.10 = " DISP-RES.

      * もう1つ：A を B で割った値を小数2桁で（参考）
           MOVE 0 TO WS-RES
           COMPUTE WS-RES ROUNDED = WS-A / WS-B
           MOVE WS-RES TO DISP-RES
           DISPLAY "[COMPUTE]    A/B         = " DISP-RES.

           DISPLAY "=== EX03 四則計算（教育用）終了 ===".
           STOP RUN.

