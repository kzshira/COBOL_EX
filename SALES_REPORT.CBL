       IDENTIFICATION DIVISION.
       PROGRAM-ID. SALES-REPORT.
       AUTHOR. GEMINI-AI.

      ****************************************************************
      * 1. 環境部: ファイル入出力の定義                             *
      ****************************************************************
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT SALES-INPUT-FILE ASSIGN TO 'SALES.DAT'
               ORGANIZATION IS LINE SEQUENTIAL.  *> 行順ファイル
           SELECT REPORT-OUTPUT-FILE ASSIGN TO 'REPORT.PRT'.

      ****************************************************************
      * 2. データ部: 変数、ファイルレイアウト、作業域の定義         *
      ****************************************************************
       DATA DIVISION.
       FILE SECTION.
      * 入力ファイル（トランザクション）のレコード定義
       FD  SALES-INPUT-FILE.
       01  SALES-REC.
           05  IN-SHOP-CODE    PIC X(3).  *> 店舗コード (キー項目)
           05  IN-PRODUCT-ID   PIC X(5).  *> 商品ID
           05  IN-SALES-AMOUNT PIC 9(7).  *> 売上金額 (7桁整数)
           05  FILLER          PIC X(65). *> 残りの空き領域

      * 出力ファイル（レポート）のレコード定義
       FD  REPORT-OUTPUT-FILE.
       01  REPORT-LINE         PIC X(80).

       WORKING-STORAGE SECTION.
      * フラグ変数
       01  WS-FLAGS.
           05  WS-EOF-FLAG         PIC X(1) VALUE 'N'.
               88  END-OF-FILE     VALUE 'Y'.

      * 集計用変数
       01  WS-TOTAL-AREAS.
           05  WS-PREV-SHOP-CODE   PIC X(3).      *> 前回処理した店舗コード
           05  WS-SHOP-SUBTOTAL    PIC 9(10)V99.  *> 店舗別小計
           05  WS-GRAND-TOTAL      PIC 9(13)V99.  *> 全体合計

      * 印字行の定義
       01  REPORT-HEADER.
           05  PIC X(20) VALUE SPACES.
           05  PIC X(25) VALUE 'SALES REPORT - DAILY'.

      *01  DETAIL-LINE.
      *    05  PIC X(5) VALUE SPACES.
      *    05  DL-SHOP-CODE        PIC X(3).
      *    05  PIC X(5) VALUE SPACES.
      *    05  DL-PRODUCT-ID       PIC X(5).
      *    05  PIC X(10) VALUE SPACES.
      *    05  DL-SALES-AMOUNT     PIC Z(9)9.

       01  SUBTOTAL-LINE.
           05  PIC X(10) VALUE SPACES.
           05  PIC X(13) VALUE 'SUBTOTAL FOR'.
           05  SL-SHOP-CODE        PIC X(3).
           05  PIC X(5) VALUE SPACES.
           05  SL-SUBTOTAL-AMOUNT  PIC Z,ZZZ,ZZ9.99.

       01  GRANDTOTAL-LINE.
           05  PIC X(10) VALUE SPACES.
           05  PIC X(15) VALUE 'GRAND TOTAL:'.
           05  PIC X(5) VALUE SPACES.
           05  GL-TOTAL-AMOUNT     PIC ZZ,ZZZ,ZZZ,ZZ9.99.

      ****************************************************************
      * 3. 手続き部: 処理ロジックの記述                             *
      ****************************************************************
       PROCEDURE DIVISION.
       MAIN-LOGIC SECTION.
      * メインルーチン
           PERFORM 100-INITIALIZE-RTN.

           PERFORM 200-READ-AND-PROCESS-RTN
               UNTIL END-OF-FILE.

           PERFORM 300-FINAL-BREAK-RTN.

           PERFORM 900-TERMINATE-RTN.

           STOP RUN.

      ****************************************************************
      * 100: 初期設定ルーチン
      ****************************************************************
       100-INITIALIZE-RTN.
           OPEN INPUT SALES-INPUT-FILE
                OUTPUT REPORT-OUTPUT-FILE.

           WRITE REPORT-LINE FROM REPORT-HEADER
               AFTER ADVANCING PAGE.

           PERFORM 210-READ-SALES-RTN.
           MOVE IN-SHOP-CODE TO WS-PREV-SHOP-CODE.  *> 最初のキーを保持.

      ****************************************************************
      * 200: メイン処理ループ（レコードを読み込み続ける）
      ****************************************************************
       200-READ-AND-PROCESS-RTN.
      * 制御ブレイクの判定
           IF IN-SHOP-CODE NOT = WS-PREV-SHOP-CODE
               PERFORM 400-SHOP-BREAK-RTN
           END-IF.

      * 個別レコードの処理
           PERFORM 500-PROCESS-RECORD-RTN.

      * 次のレコードを読み込む
           PERFORM 210-READ-SALES-RTN.

      ****************************************************************
      * 210: 入力ファイルからレコードを読み込む
      ****************************************************************
       210-READ-SALES-RTN.
           READ SALES-INPUT-FILE
               AT END MOVE 'Y' TO WS-EOF-FLAG.

      ****************************************************************
      * 300: 最終ブレイク処理（ファイルの終端に達した後、最後の小計を印字）
      ****************************************************************
       300-FINAL-BREAK-RTN.
           PERFORM 400-SHOP-BREAK-RTN.

      * 全体合計の印字
           MOVE WS-GRAND-TOTAL TO GL-TOTAL-AMOUNT.
           WRITE REPORT-LINE FROM GRANDTOTAL-LINE
               AFTER ADVANCING 2 LINES.

      ****************************************************************
      * 400: 店舗ブレイク処理（小計を印字し、合計をリセット）
      ****************************************************************
       400-SHOP-BREAK-RTN.
           MOVE WS-PREV-SHOP-CODE TO SL-SHOP-CODE.
           MOVE WS-SHOP-SUBTOTAL TO SL-SUBTOTAL-AMOUNT.
           WRITE REPORT-LINE FROM SUBTOTAL-LINE
               AFTER ADVANCING 1 LINE.

      * 小計領域のリセットとキー項目の更新
           MOVE ZEROS TO WS-SHOP-SUBTOTAL.
           MOVE IN-SHOP-CODE TO WS-PREV-SHOP-CODE.

      ****************************************************************
      * 500: 個別レコード処理（金額を加算し、詳細行を印字）
      ****************************************************************
       500-PROCESS-RECORD-RTN.
      * 金額の加算
           ADD IN-SALES-AMOUNT TO WS-SHOP-SUBTOTAL.
           ADD IN-SALES-AMOUNT TO WS-GRAND-TOTAL.

      * 詳細行の印字
        *>    MOVE IN-SHOP-CODE TO DL-SHOP-CODE.
        *>    MOVE IN-PRODUCT-ID TO DL-PRODUCT-ID.
        *>    MOVE IN-SALES-AMOUNT TO DL-SALES-AMOUNT.
        *>    WRITE REPORT-LINE FROM DETAIL-LINE AFTER ADVANCING 1 LINE.

      ****************************************************************
      * 900: 終了処理ルーチン
      ****************************************************************
       900-TERMINATE-RTN.
           CLOSE SALES-INPUT-FILE
                 REPORT-OUTPUT-FILE.
