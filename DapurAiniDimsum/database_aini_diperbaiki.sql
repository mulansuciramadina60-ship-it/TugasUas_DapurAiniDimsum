-- DATABASE AINI DIMSUM
-- Sinkronisasi menu: tepat 15 makanan/dimsum dan 5 minuman.
-- Pilih database yang dipakai website di phpMyAdmin sebelum mengimpor file ini.
-- File ini TIDAK membuat/memilih database baru agar tidak salah mengimpor
-- ke database lain. Pastikan nama database sama dengan DB_NAME di config.php.

CREATE TABLE IF NOT EXISTS users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(120) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL,
 role ENUM('admin','buyer') NOT NULL DEFAULT 'buyer',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(120) NOT NULL,
 category ENUM('Makanan','Minuman') NOT NULL,
 description TEXT,
 price INT NOT NULL,
 image VARCHAR(255) NOT NULL,
 badge VARCHAR(60) DEFAULT NULL,
 active TINYINT(1) DEFAULT 1
);

CREATE TABLE IF NOT EXISTS orders (
 id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NULL,
 customer_name VARCHAR(100) NOT NULL,
 phone VARCHAR(30) NOT NULL,
 address TEXT NOT NULL,
 payment_method ENUM('QRIS','Tunai','COD','Transfer Bank') NOT NULL,
 bank_name VARCHAR(40) DEFAULT NULL,
 total INT NOT NULL,
 status VARCHAR(30) DEFAULT 'Menunggu',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS order_items (
 id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT NOT NULL,
 product_id INT NULL,
 product_name VARCHAR(120) NOT NULL,
 price INT NOT NULL,
 qty INT NOT NULL,
 subtotal INT NOT NULL,
 FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE,
 FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL
);

-- Akun demo ditambahkan hanya jika email belum ada.
INSERT IGNORE INTO users(name,email,password,role) VALUES
('Admin Dimsum Aini','admin@dimsumaini.test','$2y$12$JSnUQPudHDkUI8hHc6UA3e9IWe032AFN8OR.1cSF/F3Wgb6GRzRn2','admin'),
('Pembeli Demo','pembeli@dimsumaini.test','$2y$12$JSnUQPudHDkUI8hHc6UA3e9IWe032AFN8OR.1cSF/F3Wgb6GRzRn2','buyer');

-- Rapikan duplikat nama yang sudah terlanjur ada, dengan mempertahankan ID terkecil.
DELETE p1
FROM products AS p1
INNER JOIN products AS p2
  ON LOWER(TRIM(p1.name)) = LOWER(TRIM(p2.name))
 AND p1.id > p2.id;

-- Pastikan nama produk unik agar impor ulang tidak membuat produk ganda.
SET @has_unique = (
  SELECT COUNT(*)
  FROM information_schema.statistics
  WHERE table_schema = DATABASE()
    AND table_name = 'products'
    AND index_name = 'uq_products_name'
);
SET @ddl = IF(
  @has_unique = 0,
  'ALTER TABLE products ADD UNIQUE KEY uq_products_name (name)',
  'SELECT 1'
);
PREPARE stmt FROM @ddl;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Sinkronkan data produk. Jika nama sudah ada, perbarui detailnya, bukan menambah duplikat.
INSERT INTO products (name, category, description, price, image, badge, active) VALUES
('Dimsum Goreng (6 pcs)','Makanan','Dimsum goreng renyah dengan isian gurih, disajikan enam potong.',18000,'dimsum-goreng.jpg','Favorit',1),
('Dimsum Mentai Love','Makanan','Dimsum lembut dengan saus mentai creamy dan taburan parsley.',39000,'dimsum-mentai-heart.jpg','Best Seller',1),
('Dimsum Mentai Birthday','Makanan','Paket spesial ulang tahun dengan saus mentai dan dekorasi Happy Birthday.',45000,'happy-birthday-mentai.jpg','Happy Birthday',1),
('Dimsum Mentai Heart','Makanan','Dimsum mentai dalam kemasan bentuk hati, cocok untuk hadiah.',65000,'dimsum-mentai-cake.jpg','Spesial',1),
('Dimsum Mix Cheese (24pcs)','Makanan','Aneka dimsum dengan topping keju leleh.',72000,'dimsum-varian.jpg','Cheese',1),
('Dimsum Mentai (6 pcs)','Makanan','Paket aneka dimsum dengan pilihan topping berbeda.',25000,'dimsum-mix.jpg','Paket',1),
('Dimsum Birthday Box','Makanan','Paket dimsum untuk perayaan ulang tahun dengan dekorasi cantik.',50000,'dimsum-birthday-box.jpg','Birthday',1),
('Dimsum Mentai Box','Makanan','Dimsum saus mentai dalam kemasan praktis.',32000,'dimsum-box.jpg','Creamy',1),
('Dimsum Birthday Special','Makanan','Paket dimsum spesial untuk merayakan hari ulang tahun.',60000,'happy-birthday-23.jpg','Birthday',1),
('Dimsum Ori','Makanan','Dimsum original dengan taburan topping oranye dan saus cocol.',20000,'dimsum-ori.webp','Menu Baru',1),
('Dimsum Mix Toping','Makanan','Aneka dimsum dengan kombinasi topping yang beragam.',25000,'dimsum-mix-toping.png','Menu Baru',1),
('Frozen Dimsum Goreng (4pcs)','Makanan','Dimsum goreng frozen berbentuk lipatan, siap disimpan dan diolah.',20000,'frozen-dimsum-goreng.webp','Frozen',1),
('Siomay Ayam (6 pcs)','Makanan','Enam siomay ayam kukus dengan tekstur lembut dan gurih.',15000,'siomay-ayam-6pcs.webp','6 pcs',1),
('Risole Mayo (1pcs)','Makanan','Risole renyah dengan isian mayo yang gurih.',3000,'risole-mayo.png','Gurih',1),
('Risole Mayo Ayam Frozen (10pcs)','Makanan','Risole mayo ayam dalam kemasan frozen, praktis disimpan.',20000,'risole-mayo-ayam-frozen.png','Frozen',1),
('Es Teh Jumbo','Minuman','Teh manis dingin yang menyegarkan.',5000,'Es-Teh-Jumbo.png',NULL,1),
('Lemon Tea','Minuman','Teh dengan rasa lemon segar.',7000,'lemon-tea.png',NULL,1),
('Pop Ice','Minuman','Minuman es blender aneka rasa.',5000,'pop-ice.png',NULL,1),
('Aneka Matcha Latte','Minuman','Pilihan matcha latte, strawberry matcha latte, dan oreo matcha.',20000,'matcha.png.png',NULL,1),
('Air Mineral','Minuman','Air mineral botol.',5000,'aqua-bottle.webp',NULL,1)
ON DUPLICATE KEY UPDATE
 category = VALUES(category),
 description = VALUES(description),
 price = VALUES(price),
 image = VALUES(image),
 badge = VALUES(badge),
 active = VALUES(active);

-- Hapus hanya produk yang tidak termasuk dalam daftar 20 menu yang ditetapkan.
-- Riwayat order dan order_items tetap ada; product_id pada item lama akan menjadi NULL
-- sesuai aturan foreign key ON DELETE SET NULL, sedangkan nama/harga item historis tetap tersimpan.
DELETE FROM products
WHERE name NOT IN (
 'Dimsum Goreng (6 pcs)',
 'Dimsum Mentai Love',
 'Dimsum Mentai Birthday',
 'Dimsum Mentai Heart',
 'Dimsum Mix Cheese (24pcs)',
 'Dimsum Mentai (6 pcs)',
 'Dimsum Birthday Box',
 'Dimsum Mentai Box',
 'Dimsum Birthday Special',
 'Dimsum Ori',
 'Dimsum Mix Toping',
 'Frozen Dimsum Goreng (4pcs)',
 'Siomay Ayam (6 pcs)',
 'Risole Mayo (1pcs)',
 'Risole Mayo Ayam Frozen (10pcs)',
 'Es Teh Jumbo',
 'Lemon Tea',
 'Pop Ice',
 'Aneka Matcha Latte',
 'Air Mineral'
);

-- Pemeriksaan akhir: hasil yang diharapkan Makanan=15, Minuman=5, total=20.
SELECT category, COUNT(*) AS jumlah_menu
FROM products
GROUP BY category
ORDER BY category;

SELECT id, name, category, price, image
FROM products
ORDER BY FIELD(category,'Makanan','Minuman'), id;


-- Akun admin DimsumaAini sesuai permintaan pemilik website.
-- Password disimpan dalam bentuk hash, bukan teks biasa.
INSERT INTO users(name,email,password,role)
VALUES ('Admin DimsumaAini','admindimsumaini.test@gmail.com','$2y$12$2KXExUIOQtt6Ll/0hOrd8uTQDORKOiH4nng..zeow0HBdFsn6aCLe','admin')
ON DUPLICATE KEY UPDATE
 name=VALUES(name),
 password=VALUES(password),
 role='admin';
