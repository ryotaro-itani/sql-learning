# 第0章：環境構築 - 解答例と解説

## 問題1: SQLiteのバージョン確認

**解答：**
```bash
sqlite3 --version
```

**解説：**
このコマンドでSQLiteのバージョンが確認できます。バージョンが表示されれば、SQLiteはインストールされています。

---

## 問題2: サンプルデータベースの作成

**解答：**
```bash
cd ~/sql-learning
sqlite3 sample_shop.db < setup/sample_db.sql
```

**解説：**
`<` はリダイレクション記号で、ファイルの内容をコマンドに入力します。これにより、`sample_db.sql` のSQLが実行され、データベースが作成されます。

---

## 問題3: データベースへの接続

**解答：**
```bash
sqlite3 sample_shop.db
```

**解説：**
`sqlite3` コマンドの後にデータベースファイル名を指定すると、そのデータベースに接続できます。プロンプトが `sqlite>` に変わったら接続成功です。

---

## 問題4: テーブル一覧の確認

**解答：**
```sql
.tables
```

**解説：**
`.tables` はSQLiteの特別なコマンド（メタコマンド）で、データベース内のテーブル一覧を表示します。通常のSQL文ではないので、セミコロンは不要です。

---

## 問題5: データの確認（1）

**解答：**
```sql
SELECT COUNT(*) FROM customers;
```

**実行結果：**
```
10
```

**解説：**
- `COUNT(*)` は集計関数で、レコードの件数を数えます
- `SELECT COUNT(*) FROM テーブル名;` でテーブル内の全レコード数を取得できます
- セミコロン（`;`）を忘れずに！

---

## 問題6: データの確認（2）

**解答：**
```sql
SELECT COUNT(*) FROM products;
```

**実行結果：**
```
13
```

**解説：**
問題5と同じパターンです。productsテーブルには13種類の商品が登録されています。

---

## 問題7: データの表示（表示形式の設定）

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
- `.headers on` でカラム名（ヘッダー）が表示されます
- `.mode column` で表形式で表示されます
- `SELECT *` はすべてのカラムを取得します
- `LIMIT 3` で最初の3件だけを取得します

---

## 問題8: データの表示（実際のデータ確認）

**解答：**
```sql
SELECT * FROM products LIMIT 5;
```

**実行結果（例）：**
```
product_id  name      category   price
----------  --------  ---------  ------
1           ノートPC  電子機器   89900
2           マウス    電子機器   2500
3           キーボード 電子機器   5800
4           モニター  電子機器   35000
5           デスク    家具       15000
```

**解説：**
- `SELECT *` で全カラムを取得
- `LIMIT 5` で最初の5件のみ取得
- 商品ID、名前、カテゴリ、価格が表示されます

---

## 問題9: データベースからの切断

**解答：**
```sql
.quit
```

または

```sql
.exit
```

**解説：**
どちらでも同じようにデータベースから切断できます。プロンプトが元に戻れば成功です。

---

## チャレンジ問題: 複数のテーブルを確認

**解答：**
```sql
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM employees;
```

**実行結果：**
```
10
13
15
24
10
```

**解説：**
各テーブルのレコード数が確認できます。このデータを使って、次の章からSQLクエリを学習していきます。

---

## よくあるエラーと対処法

### エラー1: `sqlite3: command not found`

**原因：** SQLiteがインストールされていない

**対処法：** 
- macOS: `brew install sqlite3`
- Windows: SQLite公式サイトからダウンロード
- Linux: `sudo apt-get install sqlite3`（Ubuntu/Debian）

### エラー2: `no such file or directory`

**原因：** ファイルパスが間違っている

**対処法：** 
- `pwd` で現在のディレクトリを確認
- `ls` でファイルが存在するか確認
- 正しいパスでコマンドを実行

### エラー3: `syntax error`

**原因：** SQLの構文エラー

**対処法：**
- セミコロン（`;`）を忘れていないか確認
- スペルミスがないか確認
- テーブル名やカラム名が正しいか確認

---

**第0章はここまでです。お疲れさまでした！**

次の章では、SQLの基礎を学びます。

