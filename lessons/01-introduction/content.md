# 第1章：SQLとデータベースの基礎 - 学習コンテンツ

## 1.1 SQLとは

### インプット

**SQL（Structured Query Language）**は、データベースを操作するための言語です。

**SQLの役割：**
- データベースからデータを**取り出す**（検索）
- データを**追加**する
- データを**更新**する
- データを**削除**する
- データを**集計**・**加工**する

**SQLの特徴：**
- 標準化された言語（多くのデータベースで使える）
- 人間が読みやすい（英語に近い構文）
- データベースとコミュニケーションを取るための共通言語

**SQLでできること（この学習コンテンツの範囲）：**
- ✅ データの取り出し（SELECT文）
- ✅ データの集計（COUNT, SUM, AVG等）
- ✅ データの加工（CASE式、関数等）
- ❌ データベースの構築（CREATE TABLE等）← この学習では扱いません
- ❌ データの追加・更新・削除（INSERT, UPDATE, DELETE）← この学習では扱いません

### サンプル

実際にSQLを実行してみましょう。まず、データベースに接続します：

```bash
sqlite3 sample_shop.db
```

データベースの構造を確認してみます：

```sql
.tables
```

**実行結果：**
```
customers  employees  order_items  orders  products
```

5つのテーブルがあることが確認できます。

**解説：**
- `.tables` はSQLiteの特別なコマンドで、データベース内のテーブル一覧を表示します
- テーブルは、データを整理して保存するための「箱」のようなものです
- 次のセクションで、テーブルの構造について詳しく学びます

### 実践

1. データベースに接続してください
2. `.tables` コマンドでテーブル一覧を確認してください
3. 5つのテーブル名を覚えておいてください

---

## 1.2 データベースの基本概念

### インプット

データベースは、データを整理して保存するシステムです。

**基本用語：**

1. **データベース（Database）**
   - 複数のテーブルをまとめたもの
   - 例：`sample_shop.db` は「店舗のデータベース」

2. **テーブル（Table）**
   - データを表形式で保存する「箱」
   - 例：`customers` テーブル（顧客情報）、`products` テーブル（商品情報）

3. **カラム（Column）**
   - テーブルの「列」
   - データの種類を表す
   - 例：`name`（名前）、`email`（メールアドレス）

4. **行（Row / Record）**
   - テーブルの「行」
   - 1件のデータ
   - 例：1人の顧客情報が1行

**表形式での理解：**

```
customers テーブルの例：

| customer_id | name      | email                | registration_date |
|-------------|-----------|----------------------|-------------------|
| 1           | 山田太郎  | yamada@example.com   | 2020-01-15        |
| 2           | 佐藤花子  | sato@example.com     | 2020-02-20        |
| 3           | 鈴木一郎  | suzuki@example.com   | 2020-03-10        |
```

- **カラム**: customer_id, name, email, registration_date（縦の列）
- **行**: 1行目、2行目、3行目（横の行）
- **セル**: カラムと行が交差する部分（1つのデータ）

### サンプル

実際のテーブル構造を確認してみましょう：

```sql
.schema customers
```

**実行結果：**
```
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    registration_date DATE NOT NULL
);
```

**解説：**
- `.schema` はテーブルの構造（スキーマ）を表示するコマンド
- `customer_id INTEGER PRIMARY KEY` - 顧客ID（整数型、主キー）
- `name TEXT NOT NULL` - 名前（テキスト型、必須）
- `email TEXT NOT NULL` - メールアドレス（テキスト型、必須）
- `registration_date DATE NOT NULL` - 登録日（日付型、必須）

実際のデータを見てみましょう：

```sql
.headers on
.mode column
SELECT * FROM customers LIMIT 3;
```

**実行結果：**
```
customer_id  name      email                registration_date
-----------  --------  -------------------  ------------------
1            山田太郎  yamada@example.com  2020-01-15
2            佐藤花子  sato@example.com    2020-02-20
3            鈴木一郎  suzuki@example.com  2020-03-10
```

**解説：**
- `SELECT *` はすべてのカラムを取得する
- `LIMIT 3` で最初の3行だけを取得
- カラムは縦、行は横になっていることが確認できます

### 実践

1. `.schema customers` でcustomersテーブルの構造を確認してください
2. `.schema products` でproductsテーブルの構造も確認してください
3. `SELECT * FROM products LIMIT 3;` で商品データを3件表示してください

---

## 1.3 データ型

### インプット

データベースでは、各カラムに**データ型**を指定します。データ型は、そのカラムに保存できるデータの種類を表します。

**SQLiteの主なデータ型：**

1. **INTEGER（整数型）**
   - 整数を保存
   - 例：1, 100, -50

2. **TEXT（テキスト型）**
   - 文字列を保存
   - 例：「山田太郎」、「yamada@example.com」

3. **REAL（実数型）**
   - 小数を含む数値を保存
   - 例：89900.50, 3.14

4. **DATE（日付型）**
   - 日付を保存
   - 例：2020-01-15

**実際のテーブルでの使用例：**

- `customer_id INTEGER` - 顧客IDは整数
- `name TEXT` - 名前はテキスト
- `price REAL` - 価格は小数を含む可能性がある（例：89900.50円）
- `registration_date DATE` - 登録日は日付

### サンプル

実際のテーブルでデータ型を確認してみましょう：

```sql
-- productsテーブルの構造を確認
.schema products
```

**実行結果：**
```
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price REAL NOT NULL
);
```

**解説：**
- `product_id INTEGER` - 商品IDは整数型
- `name TEXT` - 商品名はテキスト型
- `category TEXT` - カテゴリはテキスト型
- `price REAL` - 価格は実数型（小数を含む可能性がある）

実際のデータを見てみましょう：

```sql
SELECT product_id, name, price FROM products LIMIT 5;
```

**実行結果：**
```
product_id  name       price
----------  ---------  ------
1           ノートPC   89900
2           マウス     2500
3           キーボード  5800
4           モニター   35000
5           デスク     15000
```

**解説：**
- `product_id` は整数（1, 2, 3...）
- `name` はテキスト（「ノートPC」、「マウス」...）
- `price` は実数（89900, 2500...）

### 実践

1. `.schema orders` でordersテーブルの構造を確認してください
2. 各カラムのデータ型を確認してください
3. `SELECT * FROM orders LIMIT 3;` で実際のデータを確認してください

---

## 1.4 主キーと外部キー

### インプット

**主キー（Primary Key）：**
- テーブル内の各行を**一意に識別**するカラム
- 重複してはいけない
- NULL（空）ではいけない
- 例：`customer_id` - 各顧客を識別するID

**外部キー（Foreign Key）：**
- 他のテーブルの主キーを参照するカラム
- テーブル間の**関係**を表す
- 例：`orders`テーブルの`customer_id` - `customers`テーブルの`customer_id`を参照

**なぜ重要か：**
- 主キーでデータを一意に識別できる
- 外部キーでテーブル間の関係を表現できる
- データの整合性を保つことができる

**実際の例：**

```
customers テーブル:
| customer_id | name      |
|-------------|-----------|
| 1           | 山田太郎  | ← 主キー
| 2           | 佐藤花子  | ← 主キー

orders テーブル:
| order_id | customer_id | ... |
|----------|-------------|-----|
| 1        | 1           | ... | ← customer_id=1は山田太郎を参照
| 2        | 2           | ... | ← customer_id=2は佐藤花子を参照
```

### サンプル

実際のテーブル構造を確認してみましょう：

```sql
-- customersテーブルの構造
.schema customers
```

**実行結果：**
```
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ...
);
```

`PRIMARY KEY` と書かれているのが主キーです。

```sql
-- ordersテーブルの構造
.schema orders
```

**実行結果：**
```
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER NOT NULL,
    ...
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
```

**解説：**
- `order_id` は ordersテーブルの主キー
- `customer_id` は外部キー（customersテーブルのcustomer_idを参照）
- `FOREIGN KEY` と書かれているのが外部キーです

実際のデータで関係を確認してみましょう：

```sql
-- 顧客1の注文を確認
SELECT order_id, customer_id, order_date, total_amount 
FROM orders 
WHERE customer_id = 1;
```

**実行結果：**
```
order_id  customer_id  order_date   total_amount
--------  -----------  -----------  -----------
1         1            2023-03-15    92400
4         1            2023-04-10    35000
11        1            2023-05-20    1400
```

**解説：**
- 顧客ID=1（山田太郎）の注文が3件あることがわかります
- `customer_id = 1` で、customersテーブルのcustomer_id=1を参照しています
- これが外部キーの関係です

### 実践

1. `.schema order_items` でorder_itemsテーブルの構造を確認してください
2. どのカラムが主キーか、どのカラムが外部キーか確認してください
3. `SELECT * FROM order_items WHERE order_id = 1;` で注文ID=1の明細を確認してください

---

## 1.5 リレーションシップ（テーブル間の関係）

### インプット

テーブル間には、以下のような**リレーションシップ（関係）**があります：

1. **1対多（One-to-Many）**
   - 1つのレコードが、複数のレコードに関連する
   - 例：1人の顧客 → 複数の注文
   - 例：1つの注文 → 複数の注文明細

2. **多対多（Many-to-Many）**
   - 複数のレコードが、複数のレコードに関連する
   - 中間テーブルを使って表現
   - 例：複数の商品 ← order_items → 複数の注文

**実際の例：**

```
1対多の関係:
customers (1) ────< (多) orders
1人の顧客が複数の注文を持つ

orders (1) ────< (多) order_items
1つの注文が複数の明細を持つ

多対多の関係:
products (多) ────< order_items >──── (多) orders
複数の商品が複数の注文に関連
```

### サンプル

実際のデータで関係を確認してみましょう：

```sql
-- 顧客1の注文を確認
SELECT c.customer_id, c.name, o.order_id, o.order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE c.customer_id = 1;
```

**実行結果：**
```
customer_id  name      order_id  order_date
-----------  --------  --------  -----------
1            山田太郎  1         2023-03-15
1            山田太郎  4         2023-04-10
1            山田太郎  11        2023-05-20
```

**解説：**
- 顧客1（山田太郎）は3つの注文を持っています
- これは「1対多」の関係です（1人の顧客 → 複数の注文）

注文1の明細を確認してみましょう：

```sql
-- 注文1の明細を確認
SELECT o.order_id, oi.product_id, p.name, oi.quantity, oi.price
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_id = 1;
```

**実行結果：**
```
order_id  product_id  name      quantity  price
--------  ----------  --------  --------  ------
1         1           ノートPC   1         89900
1         2           マウス     1         2500
```

**解説：**
- 注文1には2つの明細があります（ノートPCとマウス）
- これも「1対多」の関係です（1つの注文 → 複数の明細）
- 商品と注文は「多対多」の関係です（複数の商品が複数の注文に関連）

**注意：**
- この章では、JOINの詳細はまだ学んでいません
- 今は「テーブル間に関係がある」ことを理解できればOKです
- JOINについては第4章で詳しく学びます

### 実践

1. 顧客2（佐藤花子）の注文を確認してみてください
2. 注文2の明細を確認してみてください
3. テーブル間の関係を理解できたか確認してください

---

## まとめ

この章では、以下のことを学びました：

- ✅ SQLとは何か、何ができるか
- ✅ データベース、テーブル、カラム、行の概念
- ✅ データ型（INTEGER, TEXT, REAL, DATE）
- ✅ 主キーと外部キーの概念
- ✅ テーブル間のリレーションシップ（1対多、多対多）

次の章から、実際にSQLクエリを書いてデータを操作していきます！

---

**次のステップ**: [exercises.md](./exercises.md) で実践問題に取り組んでから、第2章に進みましょう。

