-- SQL学習用サンプルデータベース
-- SQLite用のデータベーススクリプト

-- テーブルの作成
-- 注意: この学習コンテンツではデータベース構築はスコープ外ですが、
-- 学習用にサンプルデータベースを提供します

-- 1. customers（顧客テーブル）
CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    registration_date DATE NOT NULL
);

-- 2. products（商品テーブル）
CREATE TABLE IF NOT EXISTS products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price REAL NOT NULL
);

-- 3. orders（注文テーブル）
CREATE TABLE IF NOT EXISTS orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    total_amount REAL NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 4. order_items（注文明細テーブル）
CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    price REAL NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 5. employees（従業員テーブル）
CREATE TABLE IF NOT EXISTS employees (
    employee_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    department TEXT NOT NULL,
    hire_date DATE NOT NULL,
    salary REAL NOT NULL
);

-- サンプルデータの挿入

-- customers テーブル
INSERT INTO customers (name, email, registration_date) VALUES
('山田太郎', 'yamada@example.com', '2020-01-15'),
('佐藤花子', 'sato@example.com', '2020-02-20'),
('鈴木一郎', 'suzuki@example.com', '2020-03-10'),
('田中美咲', 'tanaka@example.com', '2021-04-05'),
('伊藤健太', 'ito@example.com', '2021-05-12'),
('高橋由美', 'takahashi@example.com', '2021-06-18'),
('渡辺雄一', 'watanabe@example.com', '2022-07-22'),
('中村さくら', 'nakamura@example.com', '2022-08-30'),
('小林大輔', 'kobayashi@example.com', '2023-01-10'),
('加藤あゆみ', 'kato@example.com', '2023-02-14');

-- products テーブル
INSERT INTO products (name, category, price) VALUES
('ノートPC', '電子機器', 89900),
('マウス', '電子機器', 2500),
('キーボード', '電子機器', 5800),
('モニター', '電子機器', 35000),
('デスク', '家具', 15000),
('チェア', '家具', 12000),
('本棚', '家具', 8000),
('ペン', '文房具', 100),
('ノート', '文房具', 300),
('ファイル', '文房具', 500),
('コーヒー', '飲料', 400),
('お茶', '飲料', 300),
('水', '飲料', 100);

-- orders テーブル
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2023-03-15', 92400),
(2, '2023-03-20', 21000),
(3, '2023-04-01', 89900),
(1, '2023-04-10', 35000),
(4, '2023-04-12', 8300),
(5, '2023-04-15', 5800),
(2, '2023-05-01', 47000),
(6, '2023-05-05', 900),
(3, '2023-05-10', 2500),
(7, '2023-05-15', 15000),
(1, '2023-05-20', 1400),
(8, '2023-06-01', 35000),
(4, '2023-06-05', 800),
(9, '2023-06-10', 107900),
(10, '2023-06-15', 12000);

-- order_items テーブル
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 89900),  -- ノートPC
(1, 2, 1, 2500),  -- マウス
(2, 5, 1, 15000), -- デスク
(2, 11, 15, 400), -- コーヒー
(3, 1, 1, 89900), -- ノートPC
(4, 4, 1, 35000), -- モニター
(5, 6, 1, 12000), -- チェア（実際の価格とは異なる可能性あり）
(5, 7, 1, 8000),  -- 本棚（実際の価格とは異なる可能性あり）
(6, 3, 1, 5800),  -- キーボード
(7, 4, 1, 35000), -- モニター
(7, 2, 1, 2500),  -- マウス
(7, 9, 10, 300),  -- ノート
(8, 8, 9, 100),   -- ペン
(9, 2, 1, 2500),  -- マウス
(10, 5, 1, 15000), -- デスク
(11, 11, 2, 400),  -- コーヒー
(11, 12, 2, 300),  -- お茶
(12, 4, 1, 35000), -- モニター
(13, 8, 8, 100),   -- ペン
(14, 1, 1, 89900), -- ノートPC
(14, 3, 1, 5800),  -- キーボード
(14, 2, 1, 2500),  -- マウス
(14, 4, 1, 35000), -- モニター
(15, 6, 1, 12000); -- チェア

-- employees テーブル
INSERT INTO employees (name, department, hire_date, salary) VALUES
('佐々木一郎', '営業部', '2018-04-01', 350000),
('山本花子', '営業部', '2019-04-01', 320000),
('松本健太', '技術部', '2018-06-01', 450000),
('井上美咲', '技術部', '2020-04-01', 400000),
('木村雄一', '技術部', '2021-04-01', 380000),
('林さくら', '人事部', '2019-04-01', 330000),
('斎藤大輔', '人事部', '2022-04-01', 300000),
('前田あゆみ', '総務部', '2020-04-01', 310000),
('岡田一郎', '総務部', '2021-04-01', 290000),
('長谷川花子', '営業部', '2022-04-01', 280000);

