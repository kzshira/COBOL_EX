import java.text.DecimalFormat;

/**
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
 */
public class EX03 {
    // 入力値（固定値：必要ならここを変えて実験）
    private static int WS_A = 1200;
    private static int WS_B = 350;
    
    // 結果（計算用）
    private static double WS_RES = 0.0;
    private static int WS_RES_INT = 0;
    private static int WS_QUOT = 0;
    private static int WS_REM = 0;
    
    // 表示用フォーマット
    private static DecimalFormat formatInt = new DecimalFormat("###,###,##0");
    private static DecimalFormat formatDec = new DecimalFormat("###,###,##0.00");
    
    public static void main(String[] args) {
        System.out.println("=== EX03 四則計算（教育用）開始 ===");
        
        String DISP_A = formatInt.format(WS_A);
        String DISP_B = formatInt.format(WS_B);
        System.out.println("A=" + DISP_A + "  B=" + DISP_B);
        
        // ------------------------------------------------------------
        // ADD：A + B
        //   例）ADD B TO A        -> Aが上書きされる
        //   例）ADD A B GIVING X  -> A+B を X に格納
        // 今回は GIVING を使用し、入力値を保持する
        // ------------------------------------------------------------
        WS_RES_INT = 0;
        WS_RES_INT = add(WS_A, WS_B);  // ADD WS-A WS-B GIVING WS-RES-INT
        String DISP_INT = formatInt.format(WS_RES_INT);
        System.out.println("[ADD]        A + B = " + DISP_INT);
        
        // ------------------------------------------------------------
        // SUBTRACT：A - B
        //   例）SUBTRACT B FROM A -> Aが上書きされる
        //   例）SUBTRACT B FROM A GIVING X -> A-B を X に格納
        // ------------------------------------------------------------
        WS_RES_INT = 0;
        WS_RES_INT = subtract(WS_A, WS_B);  // SUBTRACT WS-B FROM WS-A GIVING WS-RES-INT
        DISP_INT = formatInt.format(WS_RES_INT);
        System.out.println("[SUBTRACT]   A - B = " + DISP_INT);
        
        // ------------------------------------------------------------
        // MULTIPLY：A * B
        //   例）MULTIPLY A BY B        -> B が上書き（処理系により注意）
        //   例）MULTIPLY A BY B GIVING X -> A*B を X に格納
        // ------------------------------------------------------------
        WS_RES_INT = 0;
        WS_RES_INT = multiply(WS_A, WS_B);  // MULTIPLY WS-A BY WS-B GIVING WS-RES-INT
        DISP_INT = formatInt.format(WS_RES_INT);
        System.out.println("[MULTIPLY]   A * B = " + DISP_INT);
        
        // ------------------------------------------------------------
        // DIVIDE：A / B
        //   - 商を GIVING へ、余りを REMAINDER へ
        // ------------------------------------------------------------
        WS_QUOT = 0;
        WS_REM = 0;
        // DIVIDE WS-A BY WS-B GIVING WS-QUOT REMAINDER WS-REM
        WS_QUOT = divide(WS_A, WS_B);
        WS_REM = remainder(WS_A, WS_B);
        
        DISP_INT = formatInt.format(WS_QUOT);
        System.out.println("[DIVIDE]     A / B (QUOT) = " + DISP_INT);
        DISP_INT = formatInt.format(WS_REM);
        System.out.println("[DIVIDE]     A / B (REM ) = " + DISP_INT);
        
        // ------------------------------------------------------------
        // COMPUTE：式でまとめて計算（小数も扱う）
        // 例）(A + B) * 1.10 を小数2桁で保持
        // ------------------------------------------------------------
        WS_RES = 0.0;
        WS_RES = compute((WS_A + WS_B) * 1.10);  // COMPUTE WS-RES ROUNDED
        String DISP_RES = formatDec.format(WS_RES);
        System.out.println("[COMPUTE]    (A+B)*1.10 = " + DISP_RES);
        
        // もう1つ：A を B で割った値を小数2桁で（参考）
        WS_RES = 0.0;
        WS_RES = compute((double)WS_A / (double)WS_B);  // COMPUTE WS-RES ROUNDED
        DISP_RES = formatDec.format(WS_RES);
        System.out.println("[COMPUTE]    A/B         = " + DISP_RES);
        
        System.out.println("=== EX03 四則計算（教育用）終了 ===");
    }
    
    // ADD命令相当：GIVING機能
    private static int add(int a, int b) {
        return a + b;
    }
    
    // SUBTRACT命令相当：GIVING機能
    private static int subtract(int a, int b) {
        return a - b;
    }
    
    // MULTIPLY命令相当：GIVING機能
    private static int multiply(int a, int b) {
        return a * b;
    }
    
    // DIVIDE命令相当：商を返す
    private static int divide(int a, int b) {
        return a / b;
    }
    
    // DIVIDE命令相当：余りを返す（REMAINDER）
    private static int remainder(int a, int b) {
        return a % b;
    }
    
    // COMPUTE命令相当：ROUNDED機能（小数点以下第3位を四捨五入）
    private static double compute(double value) {
        return Math.round(value * 100.0) / 100.0;
    }
}
