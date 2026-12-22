<?php
if (!isset($pageTitle)) $pageTitle='Dimsum Aini';
$activeUser=$_SESSION['user']??null;
$prefix=str_contains($_SERVER['PHP_SELF'],'/admin/')?'../':'';
$current=basename($_SERVER['PHP_SELF']);
$isBuyer=($activeUser['role']??'')==='buyer';
$cartCount=array_sum($_SESSION['cart']??[]);
?>
<!doctype html><html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="theme-color" content="#ffffff"><title><?=h($pageTitle)?> | DimsumaAini</title><link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin><link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="<?=$prefix?>assets/css/style.css?v=20261222-admin"></head><body>
<header class="site-header"><a class="brand" href="<?=$prefix?>index.php" aria-label="DimsumaAini Beranda"><img src="<?=$prefix?>assets/images/logo-dimsum-aini.svg" alt="DimsumaAini"><span>Dimsum<span class="brand-red">aAini</span><small>HOMEMADE WITH LOVE</small></span></a><nav class="main-nav" aria-label="Navigasi utama"><a class="<?= $current==='index.php'?'active':'' ?>" href="<?=$prefix?>index.php">Beranda</a><a class="<?= $current==='tentang.php'?'active':'' ?>" href="<?=$prefix?>tentang.php">Tentang Kami</a><a class="<?= $current==='menu.php'?'active':'' ?>" href="<?=$prefix?>menu.php">Menu</a><a class="<?= $current==='kontak.php'?'active':'' ?>" href="<?=$prefix?>kontak.php">Kontak</a><?php if($isBuyer): ?><a class="nav-cart <?= $current==='cart.php'?'active':'' ?>" href="<?=$prefix?>cart.php" aria-label="Keranjang">Keranjang <span><?= (int)$cartCount ?></span></a><?php endif; ?><a class="nav-admin <?= $current==='login.php'?'active':'' ?>" href="<?=$prefix?>login.php">Masuk Admin</a></nav></header><main>
