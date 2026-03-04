import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.text.DecimalFormat;

public class EX07 {

    private static final String INPUT_FILE = "sales_cb.txt";
    private static final String OUTPUT_FILE = "break_report.txt";

    // ワーク変数 (Working Storage)
    private String oldKbn = "";
    private long subTotal = 0;
    private long grandTotal = 0;

    // 入力レコード項目
    private String inKbn = "";
    private String inItemName = "";
    private long inAmount = 0;

    private BufferedWriter writer;

    public static void main(String[] args) {
        new EX07().exec();
    }

    public void exec() {
        // try-with-resourcesでファイルを自動クローズ
        try (BufferedReader reader = Files.newBufferedReader(Paths.get(INPUT_FILE), StandardCharsets.UTF_8);
             BufferedWriter bw = Files.newBufferedWriter(Paths.get(OUTPUT_FILE), StandardCharsets.UTF_8)) {

            this.writer = bw;

            // 初回READ
            String line = reader.readLine();

            if (line != null) {
                parseRecord(line);
                oldKbn = inKbn; // キーの初期化
            }

            // メインループ (PERFORM UNTIL EOF)
            while (line != null) {
                // コントロールブレイク判定
                if (!inKbn.equals(oldKbn)) {
                    performSubTotalRtn();
                }

                // 明細処理
                writeDetail();

                // 集計
                subTotal += inAmount;
                grandTotal += inAmount;

                // 次のレコードをREAD
                line = reader.readLine();
                if (line != null) {
                    parseRecord(line);
                }
            }

            // 最後のグループの小計出力
            performSubTotalRtn();

            // 総合計出力
            writeGrandTotal();

            System.out.println("BREAK REPORT GENERATED.");

        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // レコード解析処理
    private void parseRecord(String line) {
        // COBOL定義: KBN(1) + ITEM(6) + AMOUNT(6) = 13バイト
        if (line.length() < 13) {
            line = String.format("%-13s", line); // 短い場合はパディング
        }
        inKbn = line.substring(0, 1);
        inItemName = line.substring(1, 7);
        try {
            inAmount = Long.parseLong(line.substring(7, 13).trim());
        } catch (NumberFormatException e) {
            inAmount = 0;
        }
    }

    // 小計処理 (SUB-TOTAL-RTN)
    private void performSubTotalRtn() throws IOException {
        DecimalFormat df = new DecimalFormat("#,##0");
        String outSubTot = String.format("%11s", df.format(subTotal));
        
        writer.write(String.format("%-12s : %s", "  ** SUB-TOT", outSubTot));
        writer.newLine();

        writer.write("----------------------------------------"); // セパレータ
        writer.newLine();

        subTotal = 0;
        oldKbn = inKbn; // キーの更新
    }

    // 明細出力処理
    private void writeDetail() throws IOException {
        DecimalFormat df = new DecimalFormat("#,##0");
        String outPrice = String.format("%7s", df.format(inAmount));
        
        writer.write(String.format("%-4s%-6s : %s", inKbn, inItemName, outPrice));
        writer.newLine();
    }

    // 総合計出力処理
    private void writeGrandTotal() throws IOException {
        DecimalFormat df = new DecimalFormat("#,##0");
        String outGrandTot = String.format("%11s", df.format(grandTotal));
        
        writer.write(String.format("%-12s : %s", "GRAND-TOTAL", outGrandTot));
        writer.newLine();
    }
}