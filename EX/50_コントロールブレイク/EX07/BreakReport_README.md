# BreakReport - COBOL から Java への書き換え説明

COBOL のコントロールブレイク集計プログラム（`EX7_STRUCTURED.CBL`）を Java で同等の動作になるように書き換えたものです。

## 作成したファイル

**`BreakReport.java`**

## COBOL と Java の対応関係

| COBOL | Java |
|-------|------|
| 入力 `sales_cb.txt`（区分1桁+品目6桁+金額6桁） | 同じファイルを `BufferedReader` で読み込み |
| 出力 `break_report.txt` | 同じファイルに `BufferedWriter` で出力 |
| 100-INIT | `init()` |
| 200-PROCESS-LOOP | `processLoop()` |
| 210-CHECK-BREAK | `checkBreak()` |
| 220-WRITE-DETAIL | `writeDetail()` |
| 230-ACCUMULATE | `accumulate()` |
| 250-WRITE-SUBTOTAL | `writeSubtotal()` |
| 300-FINALIZE | `finalizeReport()` |
| 400-READ-RECORD | `readRecord()` |

## 処理内容

- **区分（KBN）** が変わるたびに小計行（`** SUB-TOT`）と区切り線を出力
- 最後に **GRAND-TOTAL** を出力
- 文字コードは `MS932` を使用（必要に応じて `UTF-8` 等に変更可能）
- 空ファイルの場合は小計行を出さず、総合計のみ出力するガードを入れています

## 実行方法

`EX07` フォルダで以下を実行してください。

```bash
cd "c:\COBOL\EX\50_コントロールブレイク\EX07"
javac BreakReport.java
java BreakReport
```

`sales_cb.txt` が同じフォルダにあれば、`break_report.txt` が生成されます。既存の `sales_cb.txt`（F/V 区分・Apple/Grape/Onion/Potato）でそのまま動作します。
