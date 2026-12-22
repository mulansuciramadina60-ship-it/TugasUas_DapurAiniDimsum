<?php
require 'config.php'; $pageTitle='Menu';
$products=$pdo->query("SELECT p.* FROM products p WHERE p.active=1 AND p.id=(SELECT MIN(p2.id) FROM products p2 WHERE p2.active=1 AND LOWER(TRIM(p2.name))=LOWER(TRIM(p.name))) ORDER BY FIELD(p.category,'Makanan','Minuman'),p.id")->fetchAll();
require 'includes/header.php';
?>
<section class="page-hero menu-page-hero"><span class="eyebrow">PILIHAN DARI DAPUR KAMI</span><h1>Menu lezat untuk<br>setiap <em>suasana.</em></h1><p>Pilih favoritmu, nikmati kelezatannya, dan bagikan kebahagiaan bersama orang tersayang.</p><?php if(($_SESSION['user']['role']??'')==='buyer'): ?><a class="cart-shortcut" href="cart.php">Lihat Keranjang →</a><?php endif; ?></section>
<div class="filterbar"><button class="filter active" data-filter="Semua">Semua Menu</button><button class="filter" data-filter="Makanan">Dimsum & Makanan</button><button class="filter" data-filter="Minuman">Minuman</button></div>
<section class="products menu-products" id="products"><?php foreach($products as $p): ?><?php
$imageName=basename((string)($p['image']??''));
if (stripos($p['name'],'Air Mineral')!==false) $imageName='aqua-bottle.webp';
$imagePath=__DIR__.'/assets/images/'.$imageName;
if ($imageName==='' || !is_file($imagePath)) $imageName='aqua-bottle.webp';
?>
<article class="product" data-category="<?=h($p['category'])?>"><div class="product-img"><img src="assets/images/<?=h($imageName)?>" alt="<?=h($p['name'])?>" loading="lazy" onerror="this.onerror=null;this.src='assets/images/aqua-bottle.webp'"><?php if($p['badge']): ?><span class="badge"><?=h($p['badge'])?></span><?php endif; ?></div><div class="product-info"><small><?=h($p['category'])?></small><h3><?=h($p['name'])?></h3><p><?=h($p['description'])?></p><div class="product-bottom"><b><?=rupiah($p['price'])?></b><form method="post" action="cart.php"><input type="hidden" name="product_id" value="<?=$p['id']?>"><button class="add" name="add" value="1" aria-label="Tambah <?=h($p['name'])?> ke keranjang">+</button></form></div></div></article><?php endforeach; ?></section>
<section class="menu-bottom-cta"><h2>Sudah menemukan <em>favoritmu?</em></h2><p>Pesan sekarang dan nikmati dimsum pilihan DimsumaAini.</p><a class="btn" href="https://wa.me/6283110772017?text=Halo%20DimsumaAini%2C%20saya%20ingin%20memesan." target="_blank" rel="noopener">Pesan via WhatsApp →</a></section>
<?php require 'includes/footer.php'; ?>
