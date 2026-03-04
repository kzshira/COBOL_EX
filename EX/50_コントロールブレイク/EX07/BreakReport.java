import java.io.*;
import java.nio.charset.Charset;
import java.nio.file.*;
import java.util.*;

/**
 * 構造化COBOL版に相当：コントロールブレイク付き集計レポート
 * 入力: sales_cb.txt (区分1桁 + 品目名6桁 + 金額6桁)
 * 出力: break_report.txt
 */
public class BreakReport {

    private static final String INPUT_FILE = "sales_cb.txt";
    private static final String OUTPUT_FILE = "break_report.txt";
    private static final Charset CHARSET = Charset.forName("MS932"); // 必要に応じて UTF-8 等に変更

    private String oldKbn = " ";
    private long subTotal = 0;
    private long grandTotal = 0;
    private boolean eof = false;
    private boolean hasReadOneRecord = false;

    private String currentKbn = "";
    private String currentItemName;
    private long currentAmount;

    public static void main(String[] args) {
        BreakReport report = new BreakReport();
        report.run();
    }

    public void run() {
        try (BufferedReader in = Files.newBufferedReader(Paths.get(INPUT_FILE), CHARSET);
             BufferedWriter out = Files.newBufferedWriter(Paths.get(OUTPUT_FILE), CHARSET)) {

            init(in);
            processLoop(in, out);
            finalizeReport(out);

        } catch (IOException e) {
            System.err.println("ERROR: " + e.getMessage());
        }
    }

    /**
     * 100-INIT : ファイルオープン＆1件目READ・キー初期化
     */
    private void init(BufferedReader in) throws IOException {
        readRecord(in);
        if (!eof) {
            oldKbn = currentKbn;
        }
    }

    /**
     * 200-PROCESS-LOOP : 明細ループ（ブレイク判定→明細出力→集計→READ）
     */
    private void processLoop(BufferedReader in, BufferedWriter out) throws IOException {
        while (!eof) {
            checkBreak(out);
            writeDetail(out);
            accumulate();
            readRecord(in);
        }
    }

    /**
     * 210-CHECK-BREAK : キーが変わったら小計出力
     */
    private void checkBreak(BufferedWriter out) throws IOException {
        if (!currentKbn.equals(oldKbn)) {
            writeSubtotal(out);
        }
    }

    /**
     * 220-WRITE-DETAIL : 明細行の編集＆書き出し
     */
    private void writeDetail(BufferedWriter out) throws IOException {
        String line = String.format("%-4s%-6s : %7s",
                currentKbn,
                currentItemName,
                formatAmount(currentAmount));
        out.write(line);
        out.newLine();
    }

    /**
     * 230-ACCUMULATE : 小計・総計への加算
     */
    private void accumulate() {
        subTotal += currentAmount;
        grandTotal += currentAmount;
    }

    /**
     * 250-WRITE-SUBTOTAL : コントロールブレイク時の小計出力
     */
    private void writeSubtotal(BufferedWriter out) throws IOException {
        String line = String.format("  ** SUB-TOT : %9s", formatAmount(subTotal));
        out.write(line);
        out.newLine();
        out.write("----------------------------------------");
        out.newLine();
        subTotal = 0;
        oldKbn = currentKbn;
    }

    /**
     * 300-FINALIZE : 最終小計＋総合計＋クローズ
     */
    private void finalizeReport(BufferedWriter out) throws IOException {
        // 全件READ後の小計出力（1件以上読んでいる場合のみ）
        if (hasReadOneRecord) {
            writeSubtotal(out);
        }

        // 総合計出力
        String line = String.format("GRAND-TOTAL : %9s", formatAmount(grandTotal));
        out.write(line);
        out.newLine();

        System.out.println("BREAK REPORT GENERATED.");
    }

    /**
     * 400-READ-RECORD : 1件READ＋EOFフラグ制御
     * レコード: 区分1桁 + 品目名6桁 + 金額6桁 (固定長13桁)
     */
    private void readRecord(BufferedReader in) throws IOException {
        String line = in.readLine();
        if (line == null) {
            eof = true;
            return;
        }
        hasReadOneRecord = true;
        // 固定長想定（不足時はパディング）
        line = padRight(line, 13);
        currentKbn = line.substring(0, 1);
        currentItemName = line.substring(1, 7).trim();
        String amountStr = line.substring(7, 13).trim();
        currentAmount = amountStr.isEmpty() ? 0 : Long.parseLong(amountStr);
    }

    private static String padRight(String s, int len) {
        if (s.length() >= len) return s.substring(0, len);
        StringBuilder sb = new StringBuilder(s);
        for (int i = s.length(); i < len; i++) sb.append(' ');
        return sb.toString();
    }

    /** COBOL PIC ZZZ,ZZ9 / ZZZ,ZZZ,ZZ9 に近いフォーマット（カンマ付き） */
    private static String formatAmount(long n) {
        return String.format("%,d", n);
    }
}
