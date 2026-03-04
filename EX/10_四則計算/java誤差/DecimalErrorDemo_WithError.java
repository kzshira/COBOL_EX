/**
 * 教育用サンプル：2進数計算の誤差デモ（Java版 - double使用）
 * 目的：Javaのdouble（浮動小数点・2進数）による誤差を示す
 * COBOLの10進数演算との比較用
 */
public class DecimalErrorDemo_WithError {
    
    public static void main(String[] args) {
        System.out.println("========================================");
        System.out.println("Java (double): 2進数計算の誤差デモ");
        System.out.println("========================================");
        System.out.println();
        
        // ------------------------------------------------------------
        // テストケース1：0.1 + 0.2 = 0.3 になるか？
        // ------------------------------------------------------------
        System.out.println("【テスト1】0.1 + 0.2 の計算");
        double test1_a = 0.1;
        double test1_b = 0.2;
        double test1_result = test1_a + test1_b;
        
        System.out.println("結果: " + test1_result);
        System.out.println("内部表現: " + String.format("%.20f", test1_result));
        
        if (test1_result == 0.3) {
            System.out.println("=> 正確に 0.3 です");
        } else {
            System.out.println("=> ★誤差があります！ (0.3にならない)");
        }
        System.out.println();
        
        // ------------------------------------------------------------
        // テストケース2：消費税計算（税率10%）
        // ------------------------------------------------------------
        System.out.println("【テスト2】消費税計算（税率10%）");
        double price = 12345.0;
        double taxRate = 0.10;
        double taxAmount = Math.round(price * taxRate * 100.0) / 100.0;
        double total = price + taxAmount;
        
        System.out.println(String.format("商品価格: %,.0f 円", price));
        System.out.println(String.format("消費税額: %,.2f 円", taxAmount));
        System.out.println(String.format("合計金額: %,.2f 円", total));
        System.out.println("内部表現（税額）: " + String.format("%.20f", taxAmount));
        System.out.println();
        
        // ------------------------------------------------------------
        // テストケース3：0.01を100回加算 = 1.00 になるか？
        // ------------------------------------------------------------
        System.out.println("【テスト3】0.01 を 100回加算");
        double smallValue = 0.01;
        double sumResult = 0.0;
        
        for (int i = 0; i < 100; i++) {
            sumResult += smallValue;
        }
        
        System.out.println("結果: " + String.format("%.2f", sumResult));
        System.out.println("内部表現: " + String.format("%.20f", sumResult));
        
        if (sumResult == 1.00) {
            System.out.println("=> 正確に 1.00 です");
        } else {
            System.out.println("=> ★誤差があります！ (1.00にならない)");
            System.out.println("   誤差: " + (sumResult - 1.00));
        }
        System.out.println();
        
        // ------------------------------------------------------------
        // テストケース4：10 ÷ 3 = 3.33 (小数2桁に丸める)
        // ------------------------------------------------------------
        System.out.println("【テスト4】10 ÷ 3 の計算");
        double divA = 10.0;
        double divB = 3.0;
        double divResult = Math.round((divA / divB) * 100.0) / 100.0;
        
        System.out.println("結果: " + String.format("%.2f", divResult));
        System.out.println("内部表現: " + String.format("%.20f", divResult));
        System.out.println();
        
        // ------------------------------------------------------------
        // 追加デモ：より深刻な誤差の例
        // ------------------------------------------------------------
        System.out.println("【追加デモ】より深刻な誤差の例");
        double x = 0.1;
        double y = 0.7;
        double z = x + x + x + x + x + x + x;  // 0.1 を 7回加算
        
        System.out.println("0.1 × 7 = " + String.format("%.20f", x * 7));
        System.out.println("0.1 を 7回加算 = " + String.format("%.20f", z));
        System.out.println("0.7 と比較: " + (z == y ? "等しい" : "★等しくない！"));
        System.out.println("差分: " + String.format("%.20e", Math.abs(z - y)));
        System.out.println();
        
        System.out.println("========================================");
        System.out.println("★Javaのdoubleは2進数のため誤差発生");
        System.out.println("  金融計算にはBigDecimalを使用すべき");
        System.out.println("========================================");
    }
}
