/**
 * 課題内容: 1から10までカウントアップし、3の倍数の時は「Fizz」、
 * それ以外は数字を表示してください。
 * 
 * COBOL版から変換したプログラム
 */
public class EX02 {
    public static void main(String[] args) {
        // CNT: カウンター変数 (1から10まで)
        // REM: 余り (remainder)
        
        // VARYINGを使って1から10まで繰り返す処理を
        // Javaのforループで実装
        for (int cnt = 1; cnt <= 10; cnt++) {
            // CNTを3で割った余りを計算
            int rem = cnt % 3;
            
            // EVALUATEの処理をJavaのif文で実装
            if (rem == 0) {
                // 余りが0 = 3の倍数の場合
                System.out.println("Fizz");
            } else {
                // それ以外の場合は数字を表示
                System.out.println(cnt);
            }
        }
    }
}