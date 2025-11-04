# 第1章：SQLとデータベースの基礎 - 実践問題

## 問題1: テーブル一覧の確認

データベース内のテーブル一覧を表示してください。

**SQLコマンド：**
```sql
.tables
```

**期待される結果：**
5つのテーブルが表示される

---

## 問題2: テーブル構造の確認（1）

customersテーブルの構造を確認してください。

**SQLコマンド：**
```sql
.schema customers
```

**確認ポイント：**
- customer_idが主キー（PRIMARY KEY）になっているか
- 各カラムのデータ型を確認

---

## 問題3: テーブル構造の確認（2）

productsテーブルの構造を確認してください。

**SQLコマンド：**
```sql
.schema products
```

**確認ポイント：**
- product_idが主キーになっているか
- priceのデータ型は何か（REALになっているか）

---

## 問題4: データの確認（カラムと行の理解）

customersテーブルから、最初の3件のデータを表示してください。

**SQLコマンド：**
```sql
.headers on
.mode column
SELECT * FROM customers LIMIT 3;
```

**確認ポイント：**
- カラム（縦の列）を確認：customer_id, name, email, registration_date
- 行（横の行）を確認：3行のデータが表示される

---

## 問題5: データ型の確認

productsテーブルから、商品ID、商品名、価格を5件表示してください。

**SQLコマンド：**
```sql
SELECT product_id, name, price FROM products LIMIT 5;
```

**確認ポイント：**
- product_idは整数（INTEGER）
- nameはテキスト（TEXT）
- priceは実数（REAL）

---

## 問題6: 主キーの確認

ordersテーブルの構造を確認し、主キーがどのカラムか確認してください。

**SQLコマンド：**
```sql
.schema orders
```

**確認ポイント：**
- order_idが主キー（PRIMARY KEY）になっているか

---

## 問題7: 外部キーの確認

ordersテーブルの構造を確認し、外部キーがどのカラムか確認してください。

**SQLコマンド：**
```sql
.schema orders
```

**確認ポイント：**
- customer_idが外部キー（FOREIGN KEY）になっているか
- どのテーブルのどのカラムを参照しているか

---

## 問題8: 1対多の関係の確認

顧客ID=1の顧客が、何件の注文を持っているか確認してください。

**SQLコマンド：**
```sql
SELECT COUNT(*) FROM orders WHERE customer_id = 1;
```

**期待される結果：**
```
3
```

**解説：**
- 顧客1は3件の注文を持っています
- これは「1対多」の関係です（1人の顧客 → 複数の注文）

---

## 問題9: リレーションシップの理解

order_itemsテーブルの構造を確認し、どのテーブルを参照しているか確認してください。

**SQLコマンド：**
```sql
.schema order_items
```

**確認ポイント：**
- order_idが外部キー（ordersテーブルを参照）
- product_idが外部キー（productsテーブルを参照）

---

## 問題10: データの関係性の確認

注文ID=1の注文に、何件の明細があるか確認してください。

**SQLコマンド：**
```sql
SELECT COUNT(*) FROM order_items WHERE order_id = 1;
```

**期待される結果：**
```
2
```

**解説：**
- 注文1には2件の明細があります
- これも「1対多」の関係です（1つの注文 → 複数の明細）

---

## チャレンジ問題1: 全テーブルの構造確認

すべてのテーブル（customers, products, orders, order_items, employees）の構造を確認してください。

**手順：**
```sql
.schema customers
.schema products
.schema orders
.schema order_items
.schema employees
```

**確認ポイント：**
- 各テーブルの主キーを確認
- 各テーブルの外部キーを確認
- 各カラムのデータ型を確認

---

## チャレンジ問題2: データの関係性の理解

以下の情報を確認してください：

1. 顧客ID=2の顧客が何件の注文を持っているか
2. 注文ID=2の注文に何件の明細があるか
3. テーブル間の関係を図で表現してみる

**SQLコマンド：**
```sql
-- 1. 顧客2の注文数
SELECT COUNT(*) FROM orders WHERE customer_id = 2;

-- 2. 注文2の明細数
SELECT COUNT(*) FROM order_items WHERE order_id = 2;
```

---

## 解答例

解答例は [solutions.md](./solutions.md) を参照してください。

---

**この章が完了したら、第2章：データの取り出し（SELECT文の基礎）に進みましょう！**

