       IDENTIFICATION DIVISION.
       PROGRAM-ID. SCREENIO.
       AUTHOR. GEMINI-AI.

       ENVIRONMENT DIVISION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-USER-INPUT.
           05  WS-INPUT-NAME       PIC X(20).
           05  WS-INPUT-AMOUNT     PIC 9(7)V99.

       01  WS-OUTPUT-FIELDS.
           05  WS-EDITED-AMOUNT    PIC ZZZ,ZZZ.99. *> 編集項目

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           PERFORM INPUT-PHASE.
           PERFORM OUTPUT-PHASE.
           STOP RUN.

       INPUT-PHASE.
           DISPLAY '氏名を入力してください: '.
           ACCEPT WS-INPUT-NAME.

           DISPLAY '金額を入力してください (例: 1234567.89): '.
           ACCEPT WS-INPUT-AMOUNT.

       OUTPUT-PHASE.
           DISPLAY '----------------------------------'.
           DISPLAY '入力された情報:'.
           DISPLAY '氏名: ' WS-INPUT-NAME.

           MOVE WS-INPUT-AMOUNT TO WS-EDITED-AMOUNT.
           DISPLAY '編集された金額: ' WS-EDITED-AMOUNT.
           DISPLAY '----------------------------------'.
           