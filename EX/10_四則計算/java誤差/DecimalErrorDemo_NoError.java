import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.DecimalFormat;

/**
 * 教育用サンプル：10進数計算の正確性（Java版 - BigDecimal使用）
 * 目的：JavaのBigDecimal（10進数）による正確な計算を示す
 * COBOLの10進数演算と同等の精度を実現
 */
public class DecimalErrorDemo_NoError {
    
    private static final DecimalFormat formatInt = new DecimalFormat("#,##0");
    private static final DecimalFormat formatDec = new DecimalFormat("#,##0.00");
    
    public static void main(String[] args) {
        System.out.println("========================================");
        System.out.println("Java (BigDecimal): 10進数計算の正確性");
        System.out.println("========================================");
        System.out.println();
        
        // ------------------------------------------------------------
        // テストケース1：0.1 + 0.2 = 0.3 になるか？
        // ------------------------------------------------------------
        System.out.println("【テスト1】0.1 + 0.2 の計算");
        BigDecimal test1_a = new BigDecimal("0.1");
        BigDecimal test1_b = new BigDecimal("0.2");
        BigDecimal test1_result = test1_a.add(test1_b);
        
        System.out.println("結果: " + test1_result);
        System.out.println("文字列表現: " + test1_result.toPlainString());
        
        if (test1_result.compareTo(new BigDecimal("0.3")) == 0) {
            System.out.println("=> 正確に 0.3 です");
        } else {
            System.out.println("=> 誤差があります");
        }
        System.out.println();
        
        // ------------------------------------------------------------
        // テストケース2：消費税計算（税率10%）
        // ------------------------------------------------------------
        System.out.println("【テスト2】消費税計算（税率10%）");
        BigDecimal price = new BigDecimal("12345");
        BigDecimal taxRate = new BigDecimal("0.10");
        
        // 税額を計算（小数点以下2桁に四捨五入）
        BigDecimal taxAmount = price.multiply(taxRate)
                                    .setScale(2, RoundingMode.HALF_UP);
        BigDecimal total = price.add(taxAmount);
        
        System.out.println("商品価格: " + formatInt.format(price) + " 円");
        System.out.println("消費税額: " + formatDec.format(taxAmount) + " 円");
        System.out.println("合計金額: " + formatDec.format(total) + " 円");
        System.out.println("内部表現（税額）: " + taxAmount.toPlainString());
        System.out.println();
        
        // ------------------------------------------------------------
        // テストケース3：0.01を100回加算 = 1.00 になるか？
        // ------------------------------------------------------------
        System.out.println("【テスト3】0.01 を 100回加算");
        BigDecimal smallValue = new BigDecimal("0.01");
        BigDecimal sumResult = BigDecimal.ZERO;
        
        for (int i = 0; i < 100; i++) {
            sumResult = sumResult.add(smallValue);
        }
        
        System.out.println("結果: " + formatDec.format(sumResult));
        System.out.println("内部表現: " + sumResult.toPlainString());
        
        if (sumResult.compareTo(new BigDecimal("1.00")) == 0) {
            System.out.println("=> 正確に 1.00 です");
        } else {
            System.out.println("=> 誤差があります");
        }
        System.out.println();
        
        // ------------------------------------------------------------
        // テストケース4：10 ÷ 3 = 3.33 (小数2桁に丸める)
        // ------------------------------------------------------------
        System.out.println("【テスト4】10 ÷ 3 の計算");
        BigDecimal divA = new BigDecimal("10");
        BigDecimal divB = new BigDecimal("3");
        BigDecimal divResult = divA.divide(divB, 2, RoundingMode.HALF_UP);
        
        System.out.println("結果: " + formatDec.format(divResult));
        System.out.println("内部表現: " + divResult.toPlainString());
        System.out.println();
        
        // ------------------------------------------------------------
        // 追加デモ：doubleと比較
        // ------------------------------------------------------------
        System.out.println("【追加デモ】doubleとの比較");
        BigDecimal x = new BigDecimal("0.1");
        BigDecimal y = new BigDecimal("0.7");
        BigDecimal z = BigDecimal.ZERO;
        
        for (int i = 0; i < 7; i++) {
            z = z.add(x);
        }
        
        System.out.println("0.1 × 7 = " + x.multiply(new BigDecimal("7")).toPlainString());
        System.out.println("0.1 を 7回加算 = " + z.toPlainString());
        System.out.println("0.7 と比較: " + (z.compareTo(y) == 0 ? "等しい" : "等しくない"));
        
        // doubleの場合
        double dx = 0.1;
        double dz = 0.0;
        for (int i = 0; i < 7; i++) {
            dz += dx;
        }
        System.out.println();
        System.out.println("【参考】doubleの場合:");
        System.out.println("0.1 を 7回加算 = " + String.format("%.20f", dz));
        System.out.println("0.7 と比較: " + (dz == 0.7 ? "等しい" : "★等しくない！"));
        System.out.println();
        
        // ------------------------------------------------------------
        // 金融計算の例：複利計算
        // ------------------------------------------------------------
        System.out.println("【実用例】複利計算（元金100万円、年利2.5%、3年）");
        BigDecimal principal = new BigDecimal("1000000");
        BigDecimal rate = new BigDecimal("0.025");
        BigDecimal years = new BigDecimal("3");
        
        // 複利計算: 元金 × (1 + 利率)^年数
        BigDecimal onePlusRate = BigDecimal.ONE.add(rate);
        BigDecimal amount = principal.multiply(
            onePlusRate.pow(years.intValue())
        ).setScale(0, RoundingMode.HALF_UP);
        
        BigDecimal interest = amount.subtract(principal);
        
        System.out.println("元金: " + formatInt.format(principal) + " 円");
        System.out.println("年利: " + rate.multiply(new BigDecimal("100")) + "%");
        System.out.println("期間: " + years + " 年");
        System.out.println("満期金額: " + formatInt.format(amount) + " 円");
        System.out.println("利息: " + formatInt.format(interest) + " 円");
        System.out.println();
        
        System.out.println("========================================");
        System.out.println("BigDecimalは10進数演算のため誤差なし");
        System.out.println("COBOLと同様の正確な金融計算が可能");
        System.out.println("========================================");
        System.out.println();
        System.out.println("【注意点】");
        System.out.println("1. コンストラクタには文字列を使用");
        System.out.println("   ○ new BigDecimal(\"0.1\")");
        System.out.println("   × new BigDecimal(0.1) ← これは誤差を含む");
        System.out.println("2. 不変オブジェクト（immutable）");
        System.out.println("   計算結果は新しいオブジェクトとして返される");
        System.out.println("3. 比較はcompareTo()を使用");
        System.out.println("   equals()はスケールも比較するため注意");
    }
}
