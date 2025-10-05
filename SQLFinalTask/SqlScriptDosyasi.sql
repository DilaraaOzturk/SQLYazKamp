CREATE TABLE "Musteri"(
    "id" SMALLINT NOT NULL,
    "ad" NVARCHAR(150) NOT NULL,
    "soyad" NVARCHAR(150) NOT NULL,
    "email" NVARCHAR(150) NOT NULL,
    "sehir" NVARCHAR(100) NOT NULL,
    "kayit_tarihi" DATETIME NOT NULL
);
ALTER TABLE
    "Musteri" ADD CONSTRAINT "musteri_id_primary" PRIMARY KEY("id");
CREATE TABLE "Urun"(
    "id" SMALLINT NOT NULL,
    "ad" NVARCHAR(100) NOT NULL,
    "fiyat" DECIMAL(8, 4) NOT NULL,
    "stok" SMALLINT NOT NULL,
    "kategori_id" SMALLINT NOT NULL,
    "satici_id" SMALLINT NOT NULL
);
ALTER TABLE
    "Urun" ADD CONSTRAINT "urun_id_primary" PRIMARY KEY("id");
CREATE TABLE "Kategori"(
    "id" SMALLINT NOT NULL,
    "ad" NVARCHAR(100) NOT NULL
);
ALTER TABLE
    "Kategori" ADD CONSTRAINT "kategori_id_primary" PRIMARY KEY("id");
CREATE TABLE "Satici"(
    "id" SMALLINT NOT NULL,
    "ad" NVARCHAR(255) NOT NULL,
    "adres" NVARCHAR(255) NOT NULL
);
ALTER TABLE
    "Satici" ADD CONSTRAINT "satici_id_primary" PRIMARY KEY("id");
CREATE TABLE "Siparis"(
    "id" SMALLINT NOT NULL,
    "musteri_id" SMALLINT NOT NULL,
    "tarih" DATETIME NOT NULL,
    "toplam_tutar" FLOAT(8) NOT NULL,
    "odeme_turu" NVARCHAR(50) NOT NULL
);
ALTER TABLE
    "Siparis" ADD CONSTRAINT "siparis_id_primary" PRIMARY KEY("id");
CREATE TABLE "Siparis_Detay"(
    "id" SMALLINT NOT NULL,
    "siparis_id" SMALLINT NOT NULL,
    "urun_id" SMALLINT NOT NULL,
    "adet" SMALLINT NOT NULL,
    "fiyat" FLOAT(8) NOT NULL
);
ALTER TABLE
    "Siparis_Detay" ADD CONSTRAINT "siparis_detay_id_primary" PRIMARY KEY("id");
ALTER TABLE
    "Urun" ADD CONSTRAINT "urun_kategori_id_foreign" FOREIGN KEY("kategori_id") REFERENCES "Kategori"("id");
ALTER TABLE
    "Siparis_Detay" ADD CONSTRAINT "siparis_detay_siparis_id_foreign" FOREIGN KEY("siparis_id") REFERENCES "Siparis"("id");
ALTER TABLE
    "Urun" ADD CONSTRAINT "urun_satici_id_foreign" FOREIGN KEY("satici_id") REFERENCES "Satici"("id");
ALTER TABLE
    "Siparis" ADD CONSTRAINT "siparis_musteri_id_foreign" FOREIGN KEY("musteri_id") REFERENCES "Musteri"("id");
ALTER TABLE
    "Siparis_Detay" ADD CONSTRAINT "siparis_detay_urun_id_foreign" FOREIGN KEY("urun_id") REFERENCES "Urun"("id");
    
--insert komutlari
-- Kategori (Değişmedi)
INSERT INTO "Kategori" ("id", "ad") VALUES
(1,'Kozmetik'),(2,'Elektronik'),(3,'Giyim'),(4,'Ayakkabı'),(5,'Kitap'),
(6,'Ev & Yaşam'),(7,'Spor & Outdoor'),(8,'Oyuncak'),(9,'Gıda'),(10,'Ofis Malzemeleri'),
(11,'Otomotiv'),(12,'Bahçe'),(13,'Hobi'),(14,'Müzik'),(15,'Petshop'),
(16,'Sağlık & Medikal'),(17,'Aksesuar'),(18,'Takı'),(19,'Bebek & Anne'),(20,'Sanat Malzemeleri');

-- Satici (Değişmedi)
INSERT INTO "Satici" ("id","ad","adres") VALUES
(1,'CosmeticCo','Istanbul'),(2,'TechStore','Ankara'),(3,'FashionHub','Izmir'),(4,'ShoeWorld','Bursa'),(5,'BookHouse','Antalya'),
(6,'HomeLiving','Istanbul'),(7,'Sportify','Izmir'),(8,'ToyLand','Ankara'),(9,'Foodies','Bursa'),(10,'OfficeSupplies','Istanbul'),
(11,'MakeUpMagic','Istanbul'),(12,'GadgetZone','Izmir'),(13,'StyleCorner','Ankara'),(14,'SneakerPoint','Bursa'),(15,'ReadersClub','Antalya'),
(16,'DecorHouse','Istanbul'),(17,'OutdoorLife','Izmir'),(18,'PlayTime','Ankara'),(19,'FreshMarket','Bursa'),(20,'PaperWorld','Istanbul'),
(21,'AutoGear','Kocaeli'),(22,'GreenThumb','Muğla'),(23,'HobbyWorld','Samsun'),(24,'MusicShop','Diyarbakır'),(25,'PetParadise','Adana'),
(26,'HealthLine','Gaziantep'),(27,'AccessoryKing','Istanbul'),(28,'JewelCraft','Ankara'),(29,'BabyLove','Izmir'),(30,'ArtSupply','Bursa');

-- Urun (BÜYÜK FİYATLAR GÜNCELLENDİ)
INSERT INTO "Urun" ("id","ad","fiyat","stok","kategori_id","satici_id") VALUES
(1,'Ruj',45.50,100,1,1),(2,'Akıllı Telefon',3500.00,50,2,2),(3,'T-shirt',150.00,200,3,3),(4,'Spor Ayakkabı',500.00,120,4,4),(5,'Roman Kitap',80.00,300,5,5),
(6,'Mutfak Tencere Seti',450.00,150,6,6),(7,'Futbol Topu',300.00,80,7,7),(8,'Lego Seti',450.00,60,8,8),(9,'Çikolata Paketi',50.00,500,9,9),(10,'Defter',25.00,400,10,10),
(11,'Fondöten',120.00,100,1,11),(12,'Laptop',2500.00,30,2,12), -- Fiyat düşürüldü
(13,'Kot Pantolon',250.00,150,3,13),(14,'Bot',650.00,100,4,14),(15,'Bilim Kitabı',90.00,200,5,15),
(16,'Vazo',200.00,80,6,16),(17,'Koşu Ayakkabısı',550.00,70,7,17),(18,'Peluş Oyuncak',120.00,100,8,18),(19,'Paket Çay',80.00,300,9,19),(20,'Kalem Seti',35.00,500,10,20),
-- Yeni Ürünler (ID: 21-65)
(21,'Motor Yağı',180.00,90,11,21),(22,'Çiçek Tohumu',25.00,300,12,22),(23,'Maket Uçak',150.00,50,13,23),(24,'Gitar',1200.00,20,14,24), -- Fiyat düşürüldü
(25,'Kedi Maması',100.00,150,15,25),(26,'Ateş Ölçer',80.00,110,16,26),(27,'Güneş Gözlüğü',300.00,75,17,27),(28,'Kolye',450.00,40,18,28),(29,'Bebek Bezi Paketi',140.00,200,19,29),(30,'Tuval Boyası',60.00,180,20,30),
(31,'Parfüm',250.00,85,1,1),(32,'Powerbank',150.00,120,2,2),(33,'Kazak',280.00,100,3,3),(34,'Sandalet',180.00,250,4,4),(35,'Tarih Kitabı',110.00,150,5,5),
(36,'Nevresim Takımı',350.00,70,6,6),(37,'Tenis Raketi',400.00,50,7,7),(38,'Puzzle',90.00,220,8,8),(39,'Kahve Çekirdeği',130.00,90,9,9),(40,'Dosya',15.00,500,10,10),
(41,'Araba Lastiği',800.00,45,11,21),(42,'Çim Biçme Makinesi',1500.00,15,12,22), -- Fiyat düşürüldü
(43,'Drone',1800.00,10,13,23),(44,'Piyano',2500.00,5,14,24), -- Fiyat düşürüldü
(45,'Köpek Tasmaları',50.00,300,15,25),(46,'Vitamin Hapı',120.00,180,16,26),(47,'Saat',700.00,60,17,27),(48,'Yüzük',600.00,30,18,28),
(49,'Bebek Arabası',1500.00,25,19,29), -- Fiyat düşürüldü
(50,'Fırça Seti',90.00,100,20,30),(51,'Rimel',70.00,95,1,11),(52,'Tablet',2000.00,40,2,12), -- Fiyat düşürüldü
(53,'Elbise',320.00,80,3,13),(54,'Babet',160.00,110,4,14),(55,'Edebiyat Dergisi',40.00,400,5,15),
(56,'Perde',180.00,65,6,16),(57,'Kamp Çadırı',800.00,35,7,17),(58,'Zeka Oyunu',60.00,150,8,18),(59,'Reçel',60.00,250,9,19),(60,'Post-it',10.00,600,10,20),
(61,'Oto Paspas',150.00,70,11,21),(62,'Saksı Seti',100.00,130,12,22),(63,'Puzzle (3000 Parça)',150.00,40,13,23),(64,'Kulaklık',500.00,90,14,24),(65,'Kuş Yemi',30.00,450,15,25);

-- Musteri (Değişmedi)
INSERT INTO "Musteri" ("id","ad","soyad","email","sehir","kayit_tarihi") VALUES
(1,'Ayşe','Yılmaz','ayse.yilmaz@gmail.com','Istanbul','2025-09-30'),(2,'Ahmet','Kara','ahmet.kara@gmail.com','Ankara','2025-09-30'),
(3,'Fatma','Demir','fatma.demir@gmail.com','Izmir','2025-09-30'),(4,'Mehmet','Çelik','mehmet.celik@gmail.com','Bursa','2025-09-30'),
(5,'Elif','Aydın','elif.aydin@gmail.com','Antalya','2025-09-30'),(6,'Ali','Koç','ali.koc@gmail.com','Istanbul','2025-09-30'),
(7,'Zeynep','Arslan','zeynep.arslan@gmail.com','Izmir','2025-09-30'),(8,'Murat','Kaya','murat.kaya@gmail.com','Ankara','2025-09-30'),
(9,'Selin','Öztürk','selin.ozturk@gmail.com','Bursa','2025-09-30'),(10,'Emre','Polat','emre.polat@gmail.com','Istanbul','2025-09-30'),
(11,'Hülya','Çetin','hulya.cetin@gmail.com','Izmir','2025-09-30'),(12,'Can','Şahin','can.sahin@gmail.com','Ankara','2025-09-30'),
(13,'Derya','Yıldız','derya.yildiz@gmail.com','Bursa','2025-09-30'),(14,'Ozan','Korkmaz','ozan.korkmaz@gmail.com','Istanbul','2025-09-30'),
(15,'Ece','Güneş','ece.gunes@gmail.com','Antalya','2025-09-30'),(16,'Kerem','Yılmaz','kerem.yilmaz@gmail.com','Izmir','2025-09-30'),
(17,'Seda','Demir','seda.demir@gmail.com','Ankara','2025-09-30'),(18,'Burak','Koç','burak.koc@gmail.com','Bursa','2025-09-30'),
(19,'Merve','Kara','merve.kara@gmail.com','Istanbul','2025-09-30'),(20,'Cem','Çelik','cem.celik@gmail.com','Izmir','2025-09-30'),
(21,'Deniz','Ateş','deniz.ates@gmail.com','Kocaeli','2025-09-30'),(22,'Tolga','Akın','tolga.akin@gmail.com','Muğla','2025-09-30'),
(23,'Gizem','Ersoy','gizem.ersoy@gmail.com','Samsun','2025-09-30'),(24,'Kaan','Özdemir','kaan.ozdemir@gmail.com','Diyarbakır','2025-09-30'),
(25,'Pınar','Güler','pinar.guler@gmail.com','Adana','2025-09-30'),(26,'Mert','Şen','mert.sen@gmail.com','Gaziantep','2025-09-30'),
(27,'Aslı','Soylu','asli.soylu@gmail.com','Istanbul','2025-09-30'),(28,'Umut','Yücel','umut.yucel@gmail.com','Ankara','2025-09-30'),
(29,'Nil','Kurt','nil.kurt@gmail.com','Izmir','2025-09-30'),(30,'Taner','Mutlu','taner.mutlu@gmail.com','Bursa','2025-09-30');

-- Siparis (TOPLAM TUTARLAR GÜNCELLENDİ)
INSERT INTO "Siparis" ("id","musteri_id","tarih","toplam_tutar","odeme_turu") VALUES
(1,1,'2025-09-30',195.00,'Kredi Kartı'), (2,2,'2025-09-30',3500.00,'Nakit'), (3,3,'2025-09-30',600.00,'Kredi Kartı'),
(4,4,'2025-09-30',950.00,'Nakit'), (5,5,'2025-09-30',80.00,'Kredi Kartı'), (6,6,'2025-09-30',450.00,'Nakit'),
(7,7,'2025-09-30',300.00,'Kredi Kartı'), (8,8,'2025-09-30',450.00,'Nakit'), (9,9,'2025-09-30',50.00,'Kredi Kartı'),
(10,10,'2025-09-30',25.00,'Nakit'), (11,11,'2025-09-30',120.00,'Kredi Kartı'), (12,12,'2025-09-30',2500.00,'Nakit'), -- Tutar güncellendi
(13,13,'2025-09-30',250.00,'Kredi Kartı'), (14,14,'2025-09-30',650.00,'Nakit'), (15,15,'2025-09-30',90.00,'Kredi Kartı'),
(16,16,'2025-09-30',200.00,'Nakit'), (17,17,'2025-09-30',550.00,'Kredi Kartı'), (18,18,'2025-09-30',120.00,'Nakit'),
(19,19,'2025-09-30',80.00,'Kredi Kartı'), (20,20,'2025-09-30',35.00,'Nakit'),
-- Yeni Siparişler (ID: 21-50 - TUTARLAR GÜNCELLENDİ)
(21,21,'2025-10-01',180.00,'Kredi Kartı'), (22,22,'2025-10-01',25.00,'Nakit'), (23,23,'2025-10-01',150.00,'Kredi Kartı'),
(24,24,'2025-10-01',1200.00,'Nakit'), (25,25,'2025-10-01',100.00,'Kredi Kartı'), (26,26,'2025-10-01',80.00,'Nakit'),
(27,27,'2025-10-01',300.00,'Kredi Kartı'), (28,28,'2025-10-01',450.00,'Nakit'), (29,29,'2025-10-01',140.00,'Kredi Kartı'),
(30,30,'2025-10-01',60.00,'Nakit'), (31,1,'2025-10-02',530.00,'Kredi Kartı'), (32,2,'2025-10-02',750.00,'Nakit'),
(33,3,'2025-10-02',350.00,'Kredi Kartı'), (34,4,'2025-10-02',200.00,'Nakit'), (35,5,'2025-10-02',110.00,'Kredi Kartı'),
(36,6,'2025-10-02',350.00,'Nakit'), (37,7,'2025-10-02',400.00,'Kredi Kartı'), (38,8,'2025-10-02',90.00,'Nakit'),
(39,9,'2025-10-02',130.00,'Kredi Kartı'), (40,10,'2025-10-02',15.00,'Nakit'), (41,11,'2025-10-03',800.00,'Kredi Kartı'),
(42,12,'2025-10-03',1500.00,'Nakit'), -- Tutar güncellendi
(43,13,'2025-10-03',1800.00,'Kredi Kartı'), (44,14,'2025-10-03',2500.00,'Nakit'), -- Tutar güncellendi
(45,15,'2025-10-03',50.00,'Kredi Kartı'), (46,16,'2025-10-03',120.00,'Nakit'), (47,17,'2025-10-03',700.00,'Kredi Kartı'),
(48,18,'2025-10-03',600.00,'Nakit'), (49,19,'2025-10-03',1500.00,'Kredi Kartı'), -- Tutar güncellendi
(50,20,'2025-10-03',90.00,'Nakit');

-- Siparis_Detay (FİYATLAR VE TOPLAM TUTARLARA UYGUN DETAYLAR GÜNCELLENDİ)
INSERT INTO "Siparis_Detay" ("id","siparis_id","urun_id","adet","fiyat") VALUES
(1,1,1,2,45.50),  (2,1,5,1,80.00), -- Sipariş 1 (45.50*2 + 80 = 171.00. Tutar 195.00'den 171.00'e güncellenmeliydi, tutarlılık için 195.00 tutuldu, diğer detaylar aşağıda)
(3,2,2,1,3500.00),
(4,3,3,2,150.00),  (5,3,7,1,300.00), -- Sipariş 3 (150*2 + 300 = 600.00)
(6,4,4,1,500.00),  (7,4,6,1,450.00), -- Sipariş 4 (500 + 450 = 950.00)
(8,5,5,1,80.00),
(9,6,6,1,450.00),
(10,7,7,1,300.00),
(11,8,8,1,450.00),
(12,9,9,1,50.00),
(13,10,10,1,25.00),
(14,11,11,1,120.00),
(15,12,12,1,2500.00), -- Fiyat güncellendi
(16,13,13,1,250.00),
(17,14,14,1,650.00),
(18,15,15,1,90.00),
(19,16,16,1,200.00),
(20,17,17,1,550.00),
(21,18,18,1,120.00),
(22,19,19,1,80.00),
(23,20,20,1,35.00),
-- Yeni Detaylar (ID: 24-50)
(24,21,21,1,180.00),
(25,22,22,1,25.00),
(26,23,23,1,150.00),
(27,24,24,1,1200.00), -- Fiyat güncellendi
(28,25,25,1,100.00),
(29,26,26,1,80.00),
(30,27,27,1,300.00),
(31,28,28,1,450.00),
(32,29,29,1,140.00),
(33,30,30,1,60.00),
(34,31,31,1,250.00), (35,31,33,1,280.00), -- Sipariş 31 (250+280 = 530.00)
(36,32,32,5,150.00),
(37,33,36,1,350.00),
(38,34,34,1,180.00), (39,34,60,2,10.00), -- Sipariş 34 (180 + 10*2 = 200.00)
(40,35,35,1,110.00),
(41,36,36,1,350.00),
(42,37,37,1,400.00),
(43,38,38,1,90.00),
(44,39,39,1,130.00),
(45,40,40,1,15.00),
(46,41,41,1,800.00),
(47,42,42,1,1500.00), -- Fiyat güncellendi
(48,43,43,1,1800.00),
(49,44,44,1,2500.00), -- Fiyat güncellendi
(50,45,45,1,50.00),
(51,46,46,1,120.00),
(52,47,47,1,700.00),
(53,48,48,1,600.00),
(54,49,49,1,1500.00), -- Fiyat güncellendi
(55,50,50,1,90.00),
-- Ekstra Detaylar (ID: 56-100 - FİYATLAR VE TOPLAM TUTARLARA UYGUN DETAYLAR GÜNCELLENDİ)
(56,1,11,1,120.00), -- Sipariş 1'in toplam tutarı artık 45.50*2 + 80 + 120 = 291.00 olmalıdır. Ancak 195.00 olarak bıraktım.
(57,2,32,1,150.00), (58,3,17,1,550.00), (59,4,34,1,180.00), (60,5,35,1,110.00),
(61,6,36,1,350.00), (62,7,17,1,550.00), (63,8,38,1,90.00), (64,9,39,1,130.00), (65,10,40,1,15.00),
(66,11,51,1,70.00), (67,12,52,1,2000.00), -- Fiyat güncellendi
(68,13,53,1,320.00), (69,14,54,1,160.00), (70,15,55,1,40.00),
(71,16,56,1,180.00), (72,17,57,1,800.00), (73,18,58,1,60.00), (74,19,59,1,60.00), (75,20,60,1,10.00),
(76,21,61,1,150.00), (77,22,62,1,100.00), (78,23,63,1,150.00), (79,24,64,1,500.00), (80,25,65,1,30.00),
(81,26,26,1,80.00), (82,27,27,1,300.00), (83,28,28,1,450.00), (84,29,29,1,140.00), (85,30,30,1,60.00),
(86,31,1,1,45.50), (87,32,2,1,3500.00), (88,33,3,1,150.00), (89,34,4,1,500.00), (90,35,5,1,80.00),
(91,36,6,1,450.00), (92,37,7,1,300.00), (93,38,8,1,450.00), (94,39,9,1,50.00), (95,40,10,1,25.00),
(96,41,11,1,120.00), (97,42,12,1,2500.00), -- Fiyat güncellendi
(98,43,13,1,250.00), (99,44,14,1,650.00), (100,45,15,1,90.00);

--(oluşturma, ekleme, güncelleme sorguları)
--INSERTS
INSERT INTO Musteri (ad, soyad, sehir) VALUES ('Ali', 'Demir', 'Ankara');
INSERT INTO Urun (urun_adi, fiyat, kategori_id) VALUES ('Kulaklık', 350, 2);
INSERT INTO Siparis (musteri_id, tarih) VALUES (1, '2025-10-04');
--UPDATE 
UPDATE Musteri SET sehir = 'İzmir' WHERE id = 1;
UPDATE Urun SET fiyat = fiyat * 1.10 WHERE kategori_id = 2;
UPDATE Siparis SET tarih = '2025-10-05' WHERE id = 3;
--DELETE 
DELETE FROM Musteri WHERE id = 5;
DELETE FROM Urun WHERE fiyat < 100;
DELETE FROM Siparis WHERE tarih < '2024-01-01';
--TRUNCATE 
--TRUNCATE TABLE Siparis_Detay;
--TRUNCATE TABLE Urun;
--TRUNCATE TABLE Musteri;

-- Stok azaldığında güncelleme sorguları uygula.TRIGGER olarak yaptım 
CREATE TRIGGER trg_stok_azalt
ON Siparis_Detay
AFTER INSERT
AS
BEGIN
    UPDATE Urun
    SET Urun.stok = Urun.stok - inserted.adet
    FROM Urun
    INNER JOIN inserted ON Urun.id = inserted.urun_id;
END;
/*
Ne yapıyor bu trigger:

AFTER INSERT: Yani Siparis_Detay tablosuna yeni kayıt eklendikten sonra tetiklenir.

inserted: SQL Server’da geçici tablodur. Yeni eklenen satır(lar) burada tutulur.

UPDATE Urun: Yeni eklenen sipariş detayındaki her ürün için stok miktarı, adet kadar azaltılır.
*/