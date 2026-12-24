CREATE DATABASE BiFincanDB;
GO

USE BiFincanDB;
GO

-- tablolar 
CREATE TABLE Ziyaretci (
    ZiyaretciID INT IDENTITY(1,1) PRIMARY KEY,
    IP_Adresi NVARCHAR(45) NOT NULL,
    ErisimTarihi DATETIME DEFAULT GETDATE()
);

CREATE TABLE Kategoriler (
    KategoriID INT IDENTITY(1,1) PRIMARY KEY,
    KategoriAdi NVARCHAR(50) NOT NULL,
    Aciklama NVARCHAR(200)
);

CREATE TABLE Urunler (
    UrunID INT IDENTITY(1,1) PRIMARY KEY,
    KategoriID INT NOT NULL,
    UrunAdi NVARCHAR(100) NOT NULL,
    Fiyat DECIMAL(10,2) NOT NULL,
    AlerjenBilgisi NVARCHAR(150) DEFAULT 'Alerjen içermez.',
    StoktaMi BIT DEFAULT 1,
    EklenmeTarihi DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (KategoriID) REFERENCES Kategoriler(KategoriID)
);

CREATE TABLE Rezervasyonlar (
    RezervasyonID INT IDENTITY(1,1) PRIMARY KEY,
    ZiyaretciID INT NULL,
    MusteriAdSoyad NVARCHAR(100) NOT NULL,
    Telefon NVARCHAR(20) NOT NULL,
    KisiSayisi INT NOT NULL,
    RezervasyonTarihi DATETIME NOT NULL,
    Durum NVARCHAR(30) DEFAULT 'Onaylandı',
    FOREIGN KEY (ZiyaretciID) REFERENCES Ziyaretci(ZiyaretciID)
);

CREATE TABLE IletisimMesajlari (
    MesajID INT IDENTITY(1,1) PRIMARY KEY,
    ZiyaretciID INT NULL,
    GonderenAdSoyad NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Konu NVARCHAR(100) NOT NULL,
    MesajMetni NVARCHAR(500) NOT NULL,
    GonderimTarihi DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ZiyaretciID) REFERENCES Ziyaretci(ZiyaretciID)
);

CREATE TABLE FranchiseBasvurulari (
    BasvuruID INT IDENTITY(1,1) PRIMARY KEY,
    ZiyaretciID INT NULL,
    AdayAdSoyad NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Telefon NVARCHAR(20) NOT NULL,
    SehirIlce NVARCHAR(80) NOT NULL,
    YatirimButcesi DECIMAL(18,2) NOT NULL,
    BasvuruTarihi DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ZiyaretciID) REFERENCES Ziyaretci(ZiyaretciID)
);
GO

-- veri girisleri
INSERT INTO Ziyaretci (IP_Adresi, ErisimTarihi) VALUES
('192.168.1.10', '2026-12-20 09:15:00'),
('192.168.1.11', '2026-12-20 10:30:00'),
('192.168.1.12', '2026-12-21 11:00:00'),
('192.168.1.13', '2026-12-21 14:20:00'),
('192.168.1.14', '2026-12-21 16:45:00'),
('192.168.1.15', '2026-12-22 10:10:00'),
('192.168.1.16', '2026-12-22 13:00:00'),
('192.168.1.17', '2026-12-22 18:30:00'),
('192.168.1.18', '2026-12-23 09:00:00'),
('192.168.1.19', '2026-12-23 12:15:00');

SELECT * FROM Ziyaretci;

INSERT INTO Kategoriler (KategoriAdi, Aciklama) VALUES
('Sıcak Kahveler', 'Taze kavrulmuş sıcak kahve çeşitleri'),
('Soğuk Kahveler', 'Buzlu ve ferahlatıcı soğuk kahveler'),
('Sıcak İçecekler', 'Sıcak çikolata, salep ve bitki çayları'),
('Soğuk İçecekler', 'Ev yapımı limonata, frozen ve milkshake'),
('Tatlılar & Pastalar', 'Günlük gelen taze pasta ve cheesecakeler'),
('Atıştırmalıklar', 'Kruvasan, tost, sandviç ve granola bowl'),
('Geleneksel Kahveler', 'Türk kahvesi ve Osmanlı dibek kahvesi'),
('Cheesecake Çeşitleri', 'San Sebastian, frambuazlı ve limonlu cheesecakeler'),
('Bitki Çayları', 'Yeşil çay, ıhlamur ve kış çayı'),
('Çekirdek Kahveler', 'Evde demlemek için paketli kahveler');

SELECT * FROM Kategoriler;

INSERT INTO Urunler (KategoriID, UrunAdi, Fiyat, AlerjenBilgisi, StoktaMi, EklenmeTarihi) VALUES
(1, 'Türk Kahvesi', 100.00, 'Alerjen içermez. (Kafein içerir)', 1, '2026-12-23'),
(1, 'Osmanlı Dibek Kahvesi', 100.00, 'Süt ve süt ürünleri (laktoz), eser miktarda kuruyemiş içerebilir.', 1, '2026-12-23'),
(1, 'Espresso', 85.00, 'Alerjen içermez. (Yüksek kafein içerir)', 1, '2026-12-23'),
(1, 'Americano', 105.00, 'Alerjen içermez. (Kafein içerir)', 1, '2026-12-23'),
(1, 'Latte', 135.00, 'Süt ve süt ürünleri (laktoz). Bitkisel süt seçeneği mevcuttur.', 1, '2026-12-23'),
(1, 'Cappuccino', 145.00, 'Süt ve süt ürünleri (laktoz). Bitkisel süt seçeneği mevcuttur.', 1, '2026-12-23'),
(1, 'Mocha', 155.00, 'Süt ve süt ürünleri (laktoz), soya lesitini (çikolata sosu).', 1, '2026-12-23'),
(1, 'White Mocha', 165.00, 'Süt ve süt ürünleri (laktoz), soya lesitini (beyaz çikolata sosu).', 1, '2026-12-23'),
(2, 'Cold Brew', 135.00, 'Alerjen içermez. (Yüksek kafein içerir)', 1, '2026-12-23'),
(2, 'Ice Mocha', 145.00, 'Süt ve süt ürünleri (laktoz), soya lesitini (çikolata sosu).', 1, '2026-12-23'),
(3, 'Sıcak Çikolata', 125.00, 'Süt ve süt ürünleri (laktoz), soya lesitini.', 1, '2026-12-23'),
(3, 'Salep', 120.00, 'Süt ve süt ürünleri (laktoz), tarçın.', 1, '2026-12-23'),
(5, 'Lotus Pasta', 150.00, 'Gluten (buğday), süt ürünleri, yumurta, soya.', 1, '2026-12-23'),
(5, 'San Sebastian', 180.00, 'Süt ürünleri (krema/peynir), yumurta.', 1, '2026-12-23'),
(6, 'Tereyağlı Kruvasan', 110.00, 'Gluten, süt ürünleri (tereyağı), yumurta.', 1, '2026-12-23');

USE BiFincanDB;
GO
SELECT * FROM Urunler;

INSERT INTO Rezervasyonlar (ZiyaretciID, MusteriAdSoyad, Telefon, KisiSayisi, RezervasyonTarihi, Durum) VALUES
(1, 'Ayşe Yılmaz', '05324567890', 2, '2026-12-25 14:00:00', 'Onaylandı'),
(2, 'Mehmet Demir', '05336543210', 4, '2026-12-25 18:30:00', 'Onaylandı'),
(3, 'Zeynep Kaya', '05349871234', 1, '2026-12-26 10:00:00', 'Beklemede'),
(4, 'Altan Çelik', '05352345678', 3, '2026-12-26 16:00:00', 'Onaylandı'),
(5, 'Beyza Şahin', '05368765432', 2, '2026-12-27 13:00:00', 'Onaylandı'),
(6, 'Alper Arslan', '05373456789', 5, '2026-12-27 19:00:00', 'Beklemede'),
(7, 'Cengiz Aydın', '05387654321', 2, '2026-12-28 15:00:00', 'Onaylandı'),
(8, 'Hüseyin Koç', '05391234567', 4, '2026-12-28 20:00:00', 'İptal'),
(9, 'Elif Öztürk', '05419876543', 2, '2026-12-29 11:30:00', 'Onaylandı'),
(10, 'Can Yıldız', '05425678901', 3, '2026-12-30 17:00:00', 'Onaylandı');

SELECT * FROM Rezervasyonlar;

INSERT INTO IletisimMesajlari (ZiyaretciID, GonderenAdSoyad, Email, Konu, MesajMetni) VALUES
(1, 'Selin Ak', 'selin.ak@gmail.com', 'Saatler', 'Hafta sonu kaça kadar açıksınız?'),
(2, 'Emre Can', 'emrecan99@hotmail.com', 'Süt', 'Laktozsuz süt var mı?'),
(3, 'Deniz Su', 'denizsu@gmail.com', 'Kayıp Eşya', 'Dün üst katta şemsiyemi unuttum bulan oldu mu'),
(4, 'Burak Mert', 'burakm@gmail.com', 'Etkinlik', 'Kulüp toplantısı için gelebilir miyiz'),
(5, 'Ece Nur', 'ecenur@outlook.com', 'Teşekkür', 'Lotus pastanız çok güzeldi'),
(6, 'Mert Ali', 'mertali@gmail.com', 'İnternet', 'Üst kattaki wifi şifresini alabilir miyim'),
(7, 'Sude Yılmaz', 'sudey@gmail.com', 'Öneri', 'Menüye matcha latte gelmesi harika olmuş'),
(8, 'Kaan Efe', 'kaanefe@gmail.com', 'Kahve', 'Türk kahvesini paket satıyor musunuz'),
(9, 'Melis Kara', 'meliskara@hotmail.com', 'Rezervasyon', 'Rezervasyon saatimi 1 saat ileri alabilir miyiz'),
(10, 'Ozan Taş', 'ozantas@gmail.com', 'İş', 'Yarı zamanlı barista arıyor musunuz');

SELECT * FROM IletisimMesajlari;

INSERT INTO FranchiseBasvurulari (ZiyaretciID, AdayAdSoyad, Email, Telefon, SehirIlce, YatirimButcesi) VALUES
(1, 'Ahmet Korkmaz', 'ahmet@gmail.com', '05553214567', 'İstanbul / Kadıköy', 1500000.00),
(2, 'Fatma Güneş', 'fatma@gmail.com', '05557891234', 'Ankara / Çankaya', 1200000.00),
(3, 'Mustafa Yavuz', 'mustafa@gmail.com', '05554567891', 'İzmir / Karşıyaka', 1350000.00),
(4, 'Gamze Tekin', 'gamze@gmail.com', '05556549872', 'Bursa / Nilüfer', 1000000.00),
(5, 'Serkan Polat', 'serkan@gmail.com', '05559873215', 'Antalya / Muratpaşa', 1800000.00),
(6, 'Derya Bulut', 'derya@gmail.com', '05551472583', 'Eskişehir / Odunpazarı', 950000.00),
(7, 'Hakan Aslan', 'hakan@gmail.com', '05553692581', 'Kocaeli / İzmit', 1100000.00),
(8, 'İrem Doğan', 'irem@gmail.com', '05552583694', 'Muğla / Bodrum', 1400000.00),
(9, 'Yusuf Çetin', 'yusuf@gmail.com', '05558529637', 'Adana / Seyhan', 1050000.00),
(10, 'Nisa Özdemir', 'nisa@gmail.com', '05557418529', 'Trabzon / Ortahisar', 900000.00);
GO

SELECT * FROM FranchiseBasvurulari;

USE BiFincanDB;
GO

-- 1) basit ve kosullu sorgu
SELECT TOP 10 UrunAdi, Fiyat, AlerjenBilgisi, StoktaMi
FROM Urunler
WHERE Fiyat >= 85
ORDER BY Fiyat DESC;

-- 2) join sorgusu
SELECT TOP 10 U.UrunID, K.KategoriAdi, U.UrunAdi, U.Fiyat
FROM Urunler U
INNER JOIN Kategoriler K ON U.KategoriID = K.KategoriID
ORDER BY K.KategoriAdi;

-- 3) group by ve count, avg 
SELECT K.KategoriAdi, COUNT(U.UrunID) AS UrunSayisi, AVG(U.Fiyat) AS OrtalamaFiyat
FROM Kategoriler K
LEFT JOIN Urunler U ON K.KategoriID = U.KategoriID
GROUP BY K.KategoriAdi;

-- 4) alt sorgu
SELECT TOP 10 UrunAdi, Fiyat
FROM Urunler
WHERE Fiyat > (SELECT MIN(Fiyat) FROM Urunler)
ORDER BY Fiyat DESC;

-- 5) update ve delete
UPDATE Urunler SET Fiyat = 90.00 WHERE UrunAdi = 'Espresso';
SELECT UrunAdi, Fiyat FROM Urunler WHERE UrunAdi = 'Espresso';

INSERT INTO IletisimMesajlari (GonderenAdSoyad, Email, Konu, MesajMetni) 
VALUES ('Ali Veli', 'ali@gmail.com', 'Deneme', 'Deneme mesajı');
DELETE FROM IletisimMesajlari WHERE GonderenAdSoyad = 'Ali Veli';

-- dahili fonksiyonlar
SELECT UPPER(UrunAdi) AS BuyukAd, LEFT(UrunAdi, 5) AS Kisaltma, CONCAT(UrunAdi, ' - ', Fiyat, ' TL') AS Etiket
FROM Urunler;

SELECT MusteriAdSoyad, RezervasyonTarihi, GETDATE() AS Bugun, DATEDIFF(DAY, GETDATE(), RezervasyonTarihi) AS KalanGun
FROM Rezervasyonlar;

SELECT COUNT(*) AS ToplamUrun, AVG(Fiyat) AS OrtFiyat, SUM(Fiyat) AS ToplamFiyat
FROM Urunler;
GO

USE BiFincanDB;
GO

-- stored procedure
CREATE OR ALTER PROCEDURE sp_UrunEkle
    @KategoriID INT,
    @UrunAdi NVARCHAR(100),
    @Fiyat DECIMAL(10,2),
    @AlerjenBilgisi NVARCHAR(150) = 'Alerjen içermez.',
    @StoktaMi BIT = 1
AS
BEGIN
    INSERT INTO Urunler (KategoriID, UrunAdi, Fiyat, AlerjenBilgisi, StoktaMi, EklenmeTarihi)
    VALUES (@KategoriID, @UrunAdi, @Fiyat, @AlerjenBilgisi, @StoktaMi, GETDATE());
END;
GO

EXEC sp_UrunEkle 2, 'Iced Caramel Macchiato', 150.00, 'Süt ve süt ürünleri (laktoz), karamel sosu.', 1;
SELECT * FROM Urunler WHERE UrunAdi = 'Iced Caramel Macchiato';
GO

-- trigger
CREATE TRIGGER trg_KategoriSilininceUrunSil
ON Kategoriler
INSTEAD OF DELETE
AS
BEGIN
    DELETE FROM Urunler WHERE KategoriID IN (SELECT KategoriID FROM deleted);
    DELETE FROM Kategoriler WHERE KategoriID IN (SELECT KategoriID FROM deleted);
END;
GO

-- index
CREATE INDEX idx_UrunAdi ON Urunler(UrunAdi);
GO

SELECT * FROM Urunler WHERE UrunAdi = 'Ice Mocha';