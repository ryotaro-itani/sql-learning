# 第1章：SQLとデータベースの基礎 - 解答例と解説

## 問題1: テーブル一覧の確認

**解答：**
```sql
.tables
```

**実行結果：**
```
customers  employees  order_items  orders  products
```

**解説：**
- `.tables` はSQLiteの特別なコマンドで、データベース内のテーブル一覧を表示します
- 5つのテーブルがあることが確認できます

---

## 問題2: テーブル構造の確認（1）

**解答：**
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
- `customer_id` が `PRIMARY KEY` になっているので、これが主キーです
- `INTEGER` は整数型、`TEXT` はテキスト型、`DATE` は日付型です
- `NOT NULL` は必須項目を意味します

---

## 問題3: テーブル構造の確認（2）

**解答：**
```sql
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
- `product_id` が主キーです
- `price` のデータ型は `REAL`（実数型）です
- 価格は小数を含む可能性があるため、REAL型が使われています

---

## 問題4: データの確認（カラムと行の理解）

**解答：**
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
- **カラム（縦の列）**: customer_id, name, email, registration_date
- **行（横の行）**: 3行のデータが表示されています
- `SELECT *` はすべてのカラムを取得します
- `LIMIT 3` で最初の3行だけを取得します

---

## 問題5: データ型の確認

**解答：**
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
- `product_id` は整数（INTEGER型）
- `name` はテキスト（TEXT型）
- `price` は実数（REAL型）ですが、このデータでは整数として表示されています

---

## 問題6: 主キーの確認

**解答：**
```sql
.schema orders
```

**実行結果：**
```
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    total_amount REAL NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
```

**解説：**
- `order_id` が `PRIMARY KEY` になっているので、これが主キーです
- 主キーは、テーブル内の各行を一意に識別するために使われます

---

## 問題7: 外部キーの確認

**解答：**
```sql
.schema orders
```

**実行結果：**
```
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    total_amount REAL NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
```

**解説：**
- `customer_id` が `FOREIGN KEY` で、`customers` テーブルの `customer_id` を参照しています
- 外部キーは、テーブル間の関係を表します
- この場合、ordersテーブルのcustomer_idは、customersテーブルのcustomer_idを参照しています

---

## 問題8: 1対多の関係の確認

**解答：**
```sql
SELECT COUNT(*) FROM orders WHERE customer_id = 1;
```

**実行結果：**
```
3
```

**解説：**
- 顧客ID=1の顧客は3件の注文を持っています
- これは「1対多」の関係です：
  - 1人の顧客（customer_id = 1）
  - 複数の注文（order_id = 1, 4, 11）

---

## 問題9: リレーションシップの理解

**解答：**
```sql
.schema order_items
```

**実行結果：**
```
CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    price REAL NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
```

**解説：**
- `order_id` が外部キーで、`orders` テーブルの `order_id` を参照しています
- `product_id` が外部キーで、`products` テーブルの `product_id` を参照しています
- order_itemsテーブルは、ordersテーブルとproductsテーブルを結ぶ中間テーブルです

---

## 問題10: データの関係性の確認

**解答：**
```sql
SELECT COUNT(*) FROM order_items WHERE order_id = 1;
```

**実行結果：**
```
2
```

**解説：**
- 注文ID=1の注文には2件の明細があります
- これも「1対多」の関係です：
  - 1つの注文（order_id = 1）
  - 複数の明細（order_item_id = 1, 2）

---

## チャレンジ問題1: 全テーブルの構造確認

**解答：**
```sql
.schema customers
.schema products
.schema orders
.schema order_items
.schema employees
```

**解説：**
各テーブルの主キーと外部キーを整理すると：

- **customers**: 主キー = customer_id
- **products**: 主キー = product_id
- **orders**: 主キー = order_id, 外部キー = customer_id（customers参照）
- **order_items**: 主キー = order_item_id, 外部キー = order_id（orders参照）, product_id（products参照）
- **employees**: 主キー = employee_id

---

## チャレンジ問題2: データの関係性の理解

**解答：**

```sql
-- 1. 顧客2の注文数
SELECT COUNT(*) FROM orders WHERE customer_id = 2;
```

**実行結果：**
```
2
```

```sql
-- 2. 注文2の明細数
SELECT COUNT(*) FROM order_items WHERE order_id = 2;
```

**実行結果：**
```
2
```

**解説：**
- 顧客2は2件の注文を持っています
- 注文2には2件の明細があります

**テーブル間の関係図：**

```
customers (1) ────< (多) orders (1) ────< (多) order_items
                      │                        │
                      │                        │
                      └────────────────────────┘
products (多) ────────< order_items >─────── (多) orders
```

- customers ↔ orders: 1対多（1人の顧客が複数の注文）
- orders ↔ order_items: 1対多（1つの注文が複数の明細）
- products ↔ order_items: 1対多（1つの商品が複数の明細に含まれる）
- products ↔ orders: 多対多（複数の商品が複数の注文に関連、order_itemsを介して）

---

## よくある質問

### Q: 主キーと外部キーの違いは？

**A:** 
- **主キー**: テーブル内の各行を一意に識別するカラム（自分のテーブル内で唯一）
- **外部キー**: 他のテーブルの主キーを参照するカラム（関係を表す）

### Q: なぜテーブルを分けるの？

**A:** 
- データの重複を避けるため
- データの整合性を保つため
- 効率的にデータを管理するため

例：顧客情報を毎回注文テーブルに保存するのではなく、customersテーブルに1回だけ保存し、IDで参照する

---

**第1章はここまでです。お疲れさまでした！**

次の章では、実際にSQLクエリを書いてデータを取得する方法を学びます。

