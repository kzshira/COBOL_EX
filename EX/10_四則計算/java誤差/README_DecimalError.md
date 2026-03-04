# 10進数計算の誤差：COBOLとJavaの比較

## 概要
このディレクトリには、COBOLとJavaにおける10進数計算の違いを解説する教育用サンプルプログラムが含まれています。

---

## プログラム一覧

### 1. DecimalErrorDemo.cbl（COBOL版）
- **言語**: COBOL
- **演算方式**: 10進数演算（Packed Decimal）
- **特徴**: 誤差なし

### 2. DecimalErrorDemo_WithError.java（Java版 - 誤差あり）
- **言語**: Java
- **データ型**: double（浮動小数点数）
- **演算方式**: 2進数演算（IEEE 754）
- **特徴**: 誤差発生

### 3. DecimalErrorDemo_NoError.java（Java版 - 誤差なし）
- **言語**: Java
- **データ型**: BigDecimal
- **演算方式**: 10進数演算
- **特徴**: 誤差なし

---

## 実行結果の比較

### テスト1: 0.1 + 0.2 の計算

| 環境 | 結果 | 正確性 |
|------|------|--------|
| COBOL | 0.3 | ✅ 正確 |
| Java (double) | 0.30000000000000004 | ❌ 誤差あり |
| Java (BigDecimal) | 0.3 | ✅ 正確 |

**解説**:
- doubleは2進数で小数を表現するため、0.1や0.2を正確に表現できない
- 0.1 + 0.2 = 0.30000000000000004 となってしまう
- COBOLとBigDecimalは10進数で表現するため正確

---

### テスト2: 消費税計算（12,345円 × 10%）

| 環境 | 税額 | 合計 | 内部表現 |
|------|------|------|----------|
| COBOL | 1,234.50円 | 13,579.50円 | 正確 |
| Java (double) | 1,234.50円 | 13,579.50円 | 1234.50000000000000000000 |
| Java (BigDecimal) | 1,234.50円 | 13,579.50円 | 1234.50 |

**解説**:
- この例では表示上は同じだが、内部表現が異なる
- doubleは末尾にゼロが並ぶ不正確な表現
- 金融計算では内部の正確性が重要

---

### テスト3: 0.01を100回加算

| 環境 | 結果 | 期待値との比較 | 誤差 |
|------|------|----------------|------|
| COBOL | 1.00 | ✅ 一致 | なし |
| Java (double) | 1.00（表示） | ❌ 不一致 | 6.66 × 10⁻¹⁶ |
| Java (BigDecimal) | 1.00 | ✅ 一致 | なし |

**内部表現**:
- COBOL: 正確に 1.00
- Java (double): 1.00000000000000070000
- Java (BigDecimal): 1.00

**解説**:
- doubleは計算を繰り返すと誤差が蓄積する
- 表示では1.00でも、内部では1.00ではない！
- 比較演算（== 1.00）が失敗する原因

---

### テスト4: 10 ÷ 3 = 3.33（四捨五入）

| 環境 | 結果 |
|------|------|
| COBOL | 3.33 |
| Java (double) | 3.33 |
| Java (BigDecimal) | 3.33 |

**解説**:
- 四捨五入後は全て同じ結果
- ただし、内部の精度管理の方法が異なる

---

## なぜ誤差が発生するのか？

### 2進数（double）の問題点

1. **10進数の小数を2進数で表現できない**
   - 0.1₁₀ = 0.0001100110011...₂（無限循環）
   - 0.2₁₀ = 0.0011001100110...₂（無限循環）
   - 有限のビット数では正確に表現不可能

2. **誤差の蓄積**
   - 繰り返し計算で誤差が累積
   - 0.01を100回加算しても正確に1.00にならない

3. **比較演算の問題**
   ```java
   double x = 0.1 + 0.2;
   if (x == 0.3) {  // ❌ false！
       // 実行されない
   }
   ```

### 10進数（COBOL / BigDecimal）の利点

1. **正確な表現**
   - 10進数の小数を10進数で表現（当然正確）
   - 0.1は正確に0.1として保存される

2. **誤差なし**
   - 計算を繰り返しても誤差が蓄積しない
   - 0.01を100回加算すると正確に1.00

3. **金融計算に最適**
   - お金の計算に必須
   - 監査・法的要件を満たす

---

## プログラムの実行方法

### COBOL版
```bash
cd EX/10_四則計算/java誤差
cobc -x DecimalErrorDemo.cbl
./DecimalErrorDemo.exe
```

### Java版（誤差あり）
```bash
cd EX/10_四則計算/java誤差
javac DecimalErrorDemo_WithError.java
java DecimalErrorDemo_WithError
```

### Java版（誤差なし）
```bash
cd EX/10_四則計算/java誤差
javac DecimalErrorDemo_NoError.java
java DecimalErrorDemo_NoError
```

---

## Javaで誤差を避けるためのベストプラクティス

### ❌ 避けるべきコード（double使用）
```java
double price = 12345.0;
double taxRate = 0.10;
double total = price * taxRate;  // 誤差あり
```

### ✅ 推奨されるコード（BigDecimal使用）
```java
BigDecimal price = new BigDecimal("12345");
BigDecimal taxRate = new BigDecimal("0.10");
BigDecimal total = price.multiply(taxRate)
                        .setScale(2, RoundingMode.HALF_UP);
```

### BigDecimal使用時の注意点

1. **コンストラクタは文字列を使用**
   ```java
   ✅ new BigDecimal("0.1")
   ❌ new BigDecimal(0.1)  // これは誤差を含む！
   ```

2. **不変オブジェクト**
   ```java
   BigDecimal a = new BigDecimal("10");
   BigDecimal b = new BigDecimal("5");
   a.add(b);  // ❌ aは変わらない
   BigDecimal c = a.add(b);  // ✅ 新しいオブジェクトを受け取る
   ```

3. **比較はcompareTo()を使用**
   ```java
   BigDecimal x = new BigDecimal("1.00");
   BigDecimal y = new BigDecimal("1.0");
   
   x.equals(y);        // ❌ false（スケールが異なる）
   x.compareTo(y) == 0; // ✅ true（値が等しい）
   ```

4. **除算時はスケール指定が必須**
   ```java
   BigDecimal a = new BigDecimal("10");
   BigDecimal b = new BigDecimal("3");
   
   a.divide(b);  // ❌ ArithmeticException（無限小数）
   a.divide(b, 2, RoundingMode.HALF_UP);  // ✅ 3.33
   ```

---

## まとめ

| 項目 | COBOL | Java (double) | Java (BigDecimal) |
|------|-------|---------------|-------------------|
| 演算方式 | 10進数 | 2進数 | 10進数 |
| 精度 | 正確 | 誤差あり | 正確 |
| 金融計算 | ✅ 最適 | ❌ 不適 | ✅ 最適 |
| パフォーマンス | 高速 | 最速 | やや遅い |
| 使いやすさ | 簡単 | 簡単 | やや複雑 |

### 結論
- **COBOLは最初から10進数演算を前提に設計**されている
- **Javaでは明示的にBigDecimalを使用**する必要がある
- **金融・会計システムでは絶対にBigDecimalを使用**すべき
- **doubleは科学技術計算用**（速度重視、多少の誤差は許容）

---

## 参考：COBOLからJavaへの移行

COBOLシステムをJavaに移行する際の重要なポイント：

1. **数値型の対応**
   - COBOL `PIC 9(7)V99` → Java `BigDecimal`
   - 単純にdoubleに変換してはいけない！

2. **四捨五入**
   - COBOL `ROUNDED` → Java `RoundingMode.HALF_UP`

3. **除算**
   - COBOL `DIVIDE A BY B GIVING C REMAINDER D`
   - Java `C = A.divide(B, scale, mode); D = A.remainder(B);`

4. **テストの重要性**
   - 元のCOBOLプログラムと完全に同じ結果が得られるか検証
   - 特に端数処理・丸め処理に注意

---

## 教育用途

このサンプルは以下の学習に適しています：

- ✅ COBOLとJavaの数値演算の違いを理解
- ✅ 浮動小数点数の誤差問題を実感
- ✅ BigDecimalの必要性を理解
- ✅ レガシーシステム移行時の注意点を学習
- ✅ 金融システム開発のベストプラクティス

---

作成日: 2026/02/16
