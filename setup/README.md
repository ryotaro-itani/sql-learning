# サンプルデータベースのセットアップ

このディレクトリには、学習用のサンプルデータベースが含まれています。

## データベースの内容

以下の5つのテーブルが含まれています：

1. **customers（顧客テーブル）** - 10件の顧客データ
2. **products（商品テーブル）** - 13種類の商品データ
3. **orders（注文テーブル）** - 15件の注文データ
4. **order_items（注文明細テーブル）** - 注文の明細データ
5. **employees（従業員テーブル）** - 10名の従業員データ

## データベースの作成方法

### 方法1: SQLiteコマンドラインから

```bash
# SQLiteを起動してデータベースを作成
sqlite3 sample_shop.db

# SQLファイルを読み込む
.read setup/sample_db.sql

# テーブルが作成されたか確認
.tables

# データが挿入されたか確認
SELECT COUNT(*) FROM customers;
```

### 方法2: DB Browser for SQLiteから

1. DB Browser for SQLiteを開く
2. 「データベースを開く」→ 新しいデータベースを作成（`sample_shop.db`として保存）
3. 「SQL実行」タブを開く
4. `setup/sample_db.sql` の内容をコピー＆ペースト
5. 「実行」ボタンをクリック

### 方法3: コマンドラインから直接実行

```bash
sqlite3 sample_shop.db < setup/sample_db.sql
```

## データベースの確認

データベースが正しく作成されたか確認するには：

```sql
-- テーブル一覧を表示
.tables

-- 各テーブルのレコード数を確認
SELECT 'customers' AS table_name, COUNT(*) AS count FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'employees', COUNT(*) FROM employees;
```

## データベースのリセット

データベースをリセットしたい場合：

```bash
# 既存のデータベースを削除
rm sample_shop.db

# 再度作成
sqlite3 sample_shop.db < setup/sample_db.sql
```

## 注意事項

- このデータベースは学習用です
- データベースの構築（CREATE TABLE等）は学習範囲外ですが、サンプルデータベースとして提供しています
- 実際の学習では、既に作成されたデータベースからデータを取得する方法を学びます

