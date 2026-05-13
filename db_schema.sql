# ************************************************************
# Sequel Ace SQL dump
# Version 20099
#
# https://sequel-ace.com/
# https://github.com/Sequel-Ace/Sequel-Ace
#
# Host: salih-server (MySQL 8.0.45-0ubuntu0.24.04.1)
# Database: ecommerce_db
# Generation Time: 2026-05-13 09:18:54 +0000
# ************************************************************


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
SET NAMES utf8mb4;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE='NO_AUTO_VALUE_ON_ZERO', SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


# Dump of table categories
# ------------------------------------------------------------

DROP TABLE IF EXISTS `categories`;

CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `description` text COLLATE utf8mb4_turkish_ci,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;

INSERT INTO `categories` (`id`, `name`, `description`, `is_active`)
VALUES
	(1,'Akıllı Telefonlar','En yeni ve güçlü akıllı telefon modelleri.',1),
	(2,'Dizüstü Bilgisayarlar','İş ve oyun için yüksek performanslı bilgisayarlar.',1),
	(3,'Giyilebilir Teknoloji','Akıllı saatler ve sağlık takip cihazları.',1),
	(4,'Ses & Müzik','Kulaklıklar, hoparlörler ve profesyonel ses sistemleri.',1),
	(5,'Aksesuarlar','Şarj cihazları, kılıflar ve diğer tamamlayıcı ürünler.',1);

/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table order_items
# ------------------------------------------------------------

DROP TABLE IF EXISTS `order_items`;

CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `unit_price`, `subtotal`)
VALUES
	(5,1,2,1,1000.00,1000.00),
	(6,1,9,1,455.00,455.00),
	(7,1,11,1,30.00,30.00),
	(8,2,7,1,100.00,100.00),
	(9,2,6,1,400.00,400.00),
	(10,2,10,1,50.00,50.00),
	(11,3,3,1,1500.00,1500.00),
	(12,4,4,1,2200.00,2200.00),
	(13,4,9,1,455.00,455.00);

/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table orders
# ------------------------------------------------------------

DROP TABLE IF EXISTS `orders`;

CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `order_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('Pending','Processing','Shipped','Completed','Canceled') COLLATE utf8mb4_turkish_ci DEFAULT 'Pending',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;

INSERT INTO `orders` (`id`, `user_id`, `order_date`, `total_amount`, `status`)
VALUES
	(1,1,'2026-05-13 01:25:12',1485.00,'Completed'),
	(2,2,'2026-05-13 12:03:52',550.00,'Completed'),
	(3,2,'2026-05-13 12:04:22',1500.00,'Processing'),
	(4,3,'2026-05-13 12:05:01',2655.00,'Pending');

/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table products
# ------------------------------------------------------------

DROP TABLE IF EXISTS `products`;

CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `description` text COLLATE utf8mb4_turkish_ci,
  `price` decimal(10,2) NOT NULL,
  `stock` int DEFAULT '0',
  `image_url` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image_url`, `is_active`, `created_at`)
VALUES
	(1,1,'Lumina Phone Pro Max','Geleceğin teknolojisi cebinizde. 6.7 inç OLED ekran, 120Hz yenileme hızı ve 108MP üçlü kamera sistemi ile sınırları zorlayın.',1200.00,45,'https://pngimg.com/uploads/smartphone/smartphone_PNG101507.png',1,'2026-05-13 00:41:33'),
	(2,1,'Lumina Phone 15','Kusursuz tasarım, tüm gün dayanan pil ömrü ve A16 Bionic işlemci ile günlük işleriniz çok daha hızlı.',1000.00,119,'https://pngimg.com/uploads/smartphone/smartphone_PNG101498.png',1,'2026-05-13 00:41:33'),
	(3,1,'Nexa Fold V','Katlanabilir ekran teknolojisinde devrim. Hem bir telefon hem de kusursuz bir tablet.',1500.00,14,'https://images.samsung.com/is/image/samsung/p6pim/ae/f2507/gallery/ae-galaxy-zflip7-f766-sm-f766bzkemea-thumb-547538659',1,'2026-05-13 00:41:33'),
	(4,2,'NexaBook Pro 16\"','Yaratıcı profesyoneller için tasarlandı. M2 Pro işlemci, 32GB RAM ve 1TB SSD ile sınır tanımaz performans.',2200.00,19,'https://cdsassets.apple.com/live/SZLF0YNV/images/sp/111901_mbp16-gray.png',1,'2026-05-13 00:41:33'),
	(5,2,'NexaBook Air 13\"','Ultra hafif ve ultra ince. Sadece 1.2kg ağırlığıyla gücü her yere taşıyın.',800.00,85,'https://www.apple.com/euro/macbook-air/e/screens_alt/images/overview/hero/hero_endframe__c67cz35iy9me_large.png',1,'2026-05-13 00:41:33'),
	(6,3,'Zenith Watch Series X','Sağlığınız bileğinizde. EKG, kan oksijen ölçümü ve 3 güne varan pil ömrüyle akıllı saati yeniden tanımlıyor.',400.00,59,'https://images.samsung.com/is/image/samsung/assets/se/f2507/pcd/watches/PCD_Whats-new_Galaxy-Watch8-Classic_264x264_mo.png?$264_264_PNG$',1,'2026-05-13 00:41:33'),
	(7,3,'Zenith Fit Band','Spor aktiviteleriniz için hafif ve suya dayanıklı fitness asistanınız.',100.00,199,'https://png.pngtree.com/png-vector/20241230/ourmid/pngtree-smart-fitness-band-with-white-strap-png-image_14916612.png',1,'2026-05-13 00:41:33'),
	(8,4,'Aura Pods Pro','Aktif gürültü engelleme teknolojisi ile dış dünyayı kapatın, müziğinize odaklanın.',300.00,150,'https://cdsassets.apple.com/live/7WUAS350/images/tech-specs/121203-airpods-4.png',1,'2026-05-13 00:41:33'),
	(9,4,'Aura Studio Max','Stüdyo kalitesinde sesi kulaklarınıza getiren, premium kafa üstü kulaklık.',455.00,28,'https://cdsassets.apple.com/live/SZLF0YNV/images/sp/111858_sp835_airpods_max.png',1,'2026-05-13 00:41:33'),
	(10,5,'Core Wireless Charger','15W hızlı kablosuz şarj destekli premium cam şarj standı.',50.00,299,'https://cdn.shopify.com/s/files/1/0493/9834/9974/products/A2503016-Anker_313_Wireless_Charger_Pad.png?v=1672495119',1,'2026-05-13 00:41:33'),
	(11,5,'Lumina Deri Kılıf','Gerçek deriden üretilmiş, zarif ve darbelere dayanıklı premium kılıf.',30.00,179,'https://png.pngtree.com/png-vector/20241013/ourmid/pngtree-phone-protective-cover-png-image_14084846.png',1,'2026-05-13 00:41:33');

/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table users
# ------------------------------------------------------------

DROP TABLE IF EXISTS `users`;

CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_turkish_ci,
  `role` enum('USER','ADMIN') COLLATE utf8mb4_turkish_ci DEFAULT 'USER',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `phone`, `address`, `role`, `created_at`)
VALUES
	(1,'Semih Efe Kara','admin@lumina.com','3a93fd47ef99ed6dfb9274820db4dab26cb06a4d135f554111a29757af605829','+90 555 111 2233','Teknoloji Vadisi, Yönetim Binası Kat: 5, İstanbul','ADMIN','2026-05-13 01:10:44'),
	(2,'Ahmet Yılmaz','ahmet.yilmaz@example.com','d3149460bd18ebcd69d6b6f8df223625ed60f7f973ce2ad834e402c9e13290cb','+90 532 444 5566','Atatürk Mah. Cumhuriyet Cad. No:12 D:4 Kadıköy, İstanbul','USER','2026-05-13 01:11:27'),
	(3,'Ayşe Demir','ayse.demir@example.com','d3149460bd18ebcd69d6b6f8df223625ed60f7f973ce2ad834e402c9e13290cb','+90 544 333 2211','Bahçelievler Mah. 7. Cadde No:34 Ankara','USER','2026-05-13 01:12:04'),
	(4,'Caner Çelik','caner.celik@example.com','d3149460bd18ebcd69d6b6f8df223625ed60f7f973ce2ad834e402c9e13290cb','+90 505 999 8877','Konak Meydanı, Denizkent Sitesi A Blok No:5 İzmir','USER','2026-05-13 01:12:37');

/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;



/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
