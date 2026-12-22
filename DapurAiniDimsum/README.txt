DIMSUMAAINI WEBSITE - VERSI DESAIN BARU
Nama folder project: tesuji_websiteaini

Pembaruan desain:
- Tampilan website disesuaikan dengan empat screenshot referensi dan gaya visual Warung Nasi Ampera.
- Navigasi utama hanya memiliki empat halaman: Beranda, Tentang Kami, Menu, dan Kontak.
- Desain responsif untuk desktop dan ponsel.
- Foto menu memakai aset yang sudah tersedia di assets/images/.
- Halaman Menu menampilkan daftar produk dari database: 15 makanan/dimsum dan 5 minuman.
- Fitur keranjang, checkout, WhatsApp, login, admin, dan QRIS yang sudah ada tetap dipertahankan.

Instalasi XAMPP:
1. Ekstrak folder tesuji_websiteaini ke C:\\xampp\\htdocs\\
2. Jalankan Apache dan MySQL.
3. Buat/pilih database bernama dimsum_aini di phpMyAdmin.
4. Import file database_aini_diperbaiki.sql ke database dimsum_aini.
5. Periksa config.php. Pengaturan awal memakai host localhost, database dimsum_aini, user root, password kosong.
6. Buka http://localhost/tesuji_websiteaini/

Akun demo sesuai data seed database:
Admin: admin@dimsumaini.test / password
Pembeli: pembeli@dimsumaini.test / password

Kontak WhatsApp: 0831-1077-2017 (tautan menggunakan format 6283110772017).

Catatan:
- Jangan import kedua file SQL sekaligus. Gunakan database_aini_diperbaiki.sql untuk data menu terbaru.
- Pastikan tabel products berisi tepat 15 kategori Makanan dan 5 kategori Minuman setelah impor.
- Foto menu dan logo sudah disertakan dalam assets/images/.
- QRIS ditampilkan pada alur pembayaran QRIS; pembayaran belum terhubung ke payment gateway.


UPDATE 22-12-2026:
- Navigasi Beranda kini memiliki tombol "Masuk Admin" di bagian atas.
- Login admin: admindimsumaini.test@gmail.com
- Password awal: password
- Import ulang database.sql (atau database_aini_diperbaiki.sql) agar akun admin baru dibuat.
  Jika database sudah berisi data website, jalankan hanya blok INSERT admin yang ditambahkan di bagian akhir SQL.
- Semua foto pada kartu menu menggunakan area 280 x 155 px; tombol + tetap berada di area harga.
- Air Mineral menggunakan assets/images/aqua-bottle.webp.
- Jalankan melalui Apache XAMPP: http://localhost/tesuji_websiteaini/
- Untuk keamanan setelah uji coba, ganti password admin dengan password pribadi yang kuat.
