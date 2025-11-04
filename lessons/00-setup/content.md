# 第0章：環境構築 - 学習コンテンツ

## 0.1 SQLiteとは

### インプット

**SQLite**は、軽量で使いやすいデータベース管理システムです。

**特徴：**
- **ファイルベース**: データベースが1つのファイルとして保存される
- **インストールが簡単**: 多くのシステムに既にインストールされている
- **サーバー不要**: データベースサーバーを起動する必要がない
- **学習に最適**: 初心者でも簡単に始められる

SQLiteは、スマートフォンのアプリやブラウザ、デスクトップアプリケーションなど、多くの場所で使われています。

### サンプル

SQLiteのバージョンを確認してみましょう：

```bash
sqlite3 --version
```

**実行結果の例：**
```
3.42.0 2023-05-16 12:36:15 831d0fb2836cf71
```

このコマンドで、SQLiteがインストールされているか、どのバージョンがインストールされているかが確認できます。

**解説：**
- `sqlite3` はSQLiteのコマンドラインツールです
- バージョンが表示されれば、SQLiteはインストールされています
- 表示されない場合は、次のセクションでインストール方法を確認しましょう

### 実践

1. ターミナル（コマンドプロンプト）を開いてください
2. `sqlite3 --version` コマンドを実行してみてください
3. バージョンが表示されるか確認してください

---

## 0.2 SQLiteのインストール

### インプット

SQLiteは多くのシステムに既にインストールされていますが、もしインストールされていない場合は、以下の方法でインストールできます。

**各OSでのインストール方法：**

1. **macOS**: 通常は既にインストールされています。ない場合はHomebrewでインストール可能
2. **Windows**: SQLiteの公式サイトからダウンロード
3. **Linux**: パッケージマネージャーでインストール

### サンプル

#### macOSでのインストール（Homebrewを使用）

```bash
# Homebrewがインストールされている場合
brew install sqlite3
```

#### Windowsでのインストール

1. [SQLite公式サイト](https://www.sqlite.org/download.html) にアクセス
2. 「Precompiled Binaries for Windows」からダウンロード
3. ダウンロードしたzipファイルを解凍
4. `sqlite3.exe` を適切な場所に配置

#### Linuxでのインストール

```bash
# Ubuntu/Debian
sudo apt-get install sqlite3

# CentOS/RHEL
sudo yum install sqlite3
```

**解説：**
- macOSでは通常、SQLiteは既にインストールされています
- Windowsでは、ダウンロードしたファイルを適切な場所に配置する必要があります
- Linuxでは、パッケージマネージャーを使うのが簡単です

### 実践

1. あなたのOSに合わせて、SQLiteがインストールされているか確認してください
2. インストールされていない場合は、上記の方法でインストールしてください
3. インストール後、`sqlite3 --version` で確認してください

---

## 0.3 DB Browser for SQLite（オプション）

### インプット

**DB Browser for SQLite**は、SQLiteデータベースを視覚的に操作できるGUIツールです。

**特徴：**
- データベースの構造を視覚的に確認できる
- SQLを実行して結果を確認できる
- データをテーブル形式で見やすい
- 初心者にも使いやすい

コマンドラインが苦手な方は、このツールを使うと学習がスムーズになります。

### サンプル

#### DB Browser for SQLiteのインストール

**macOS:**
```bash
brew install --cask db-browser-for-sqlite
```

**Windows/Linux:**
- [DB Browser for SQLite公式サイト](https://sqlitebrowser.org/) からダウンロード

**使い方の基本：**
1. DB Browser for SQLiteを起動
2. 「データベースを開く」をクリック
3. `.db` ファイルを選択
4. 「SQL実行」タブでSQLを実行

**解説：**
- DB Browser for SQLiteはオプションです。コマンドラインでも学習できます
- GUIツールがあると、データを視覚的に確認しやすくなります
- どちらを使っても学習内容は同じです

### 実践

1. DB Browser for SQLiteをインストールしてみてください（オプション）
2. インストールしたら、起動して使い方を確認してみてください

---

## 0.4 サンプルデータベースの準備

### インプット

学習用のサンプルデータベースを準備します。このデータベースには、以下の5つのテーブルが含まれています：

1. **customers（顧客テーブル）** - 顧客情報
2. **products（商品テーブル）** - 商品情報
3. **orders（注文テーブル）** - 注文情報
4. **order_items（注文明細テーブル）** - 注文の明細
5. **employees（従業員テーブル）** - 従業員情報

このデータベースを使って、様々なSQLクエリを学習していきます。

### サンプル

#### コマンドラインでデータベースを作成

```bash
# プロジェクトのルートディレクトリに移動
cd ~/sql-learning

# データベースを作成
sqlite3 sample_shop.db < setup/sample_db.sql
```

**実行結果：**
データベースファイル `sample_shop.db` が作成されます。

#### データベースに接続

```bash
sqlite3 sample_shop.db
```

**実行結果：**
```
SQLite version 3.42.0 2023-05-16 12:36:15
Enter ".help" for usage hints.
sqlite>
```

プロンプトが `sqlite>` に変わったら、データベースに接続できています。

#### テーブル一覧を確認

```sql
.tables
```

**実行結果：**
```
customers  employees  order_items  orders  products
```

5つのテーブルが作成されていることが確認できます。

#### 簡単なSQLを実行してみる

```sql
SELECT COUNT(*) FROM customers;
```

**実行結果：**
```
10
```

顧客が10人登録されていることが確認できます。

**解説：**
- `sqlite3 sample_shop.db` でデータベースに接続します
- `.tables` はテーブル一覧を表示するコマンドです（SQLではなく、SQLiteの特別なコマンド）
- `SELECT COUNT(*) FROM customers;` は、customersテーブルのレコード数を数えるSQLです
- SQLの最後にはセミコロン（`;`）が必要です

#### データベースから抜ける

```sql
.quit
```

または

```sql
.exit
```

**解説：**
- `.quit` または `.exit` でSQLiteから抜けられます

### 実践

1. サンプルデータベースを作成してください
2. データベースに接続してください
3. `.tables` でテーブル一覧を確認してください
4. `SELECT COUNT(*) FROM customers;` を実行してみてください
5. `.quit` でデータベースから抜けてください

---

## 0.5 SQL実行方法の確認

### インプット

SQLを実行する方法は2つあります：

1. **コマンドライン**: `sqlite3` コマンドを使う
2. **GUIツール**: DB Browser for SQLiteを使う

どちらを使っても学習できますが、コマンドラインも慣れておくと便利です。

### サンプル

#### コマンドラインでの実行方法

```bash
# データベースに接続
sqlite3 sample_shop.db

# SQLを実行
SELECT * FROM customers LIMIT 3;
```

**実行結果：**
```
1|山田太郎|yamada@example.com|2020-01-15
2|佐藤花子|sato@example.com|2020-02-20
3|鈴木一郎|suzuki@example.com|2020-03-10
```

#### コマンドラインの表示をきれいにする

```bash
# ヘッダーを表示
.headers on

# カラムモードに変更
.mode column

# 再度実行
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
- `.headers on` でカラム名が表示されます
- `.mode column` で表形式で表示されます
- この設定は接続中は有効です

#### DB Browser for SQLiteでの実行方法

1. DB Browser for SQLiteを起動
2. 「データベースを開く」で `sample_shop.db` を開く
3. 「SQL実行」タブを開く
4. SQLを入力して「実行」ボタンをクリック
5. 結果が下部に表示されます

**解説：**
- GUIツールの方が視覚的にわかりやすい場合があります
- どちらを使っても学習内容は同じです

### 実践

1. コマンドラインでデータベースに接続してください
2. `.headers on` と `.mode column` を設定してください
3. `SELECT * FROM products LIMIT 5;` を実行してみてください
4. 結果がきれいに表示されることを確認してください

---

## まとめ

この章では、以下のことを学びました：

- ✅ SQLiteとは何か
- ✅ SQLiteのインストール方法
- ✅ DB Browser for SQLiteの使い方（オプション）
- ✅ サンプルデータベースの準備
- ✅ SQLの実行方法

次の章から、実際にSQLを学んでいきます！

---

**次のステップ**: [exercises.md](./exercises.md) で実践問題に取り組んでから、第1章に進みましょう。

