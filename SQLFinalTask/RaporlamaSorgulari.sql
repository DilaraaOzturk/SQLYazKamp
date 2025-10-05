--Temel Sorgular
-- En çok sipariş veren 5 müşteri.
SELECT TOP 5 M.id, M.ad, M.soyad, COUNT(S.id) AS [Siparis Sayisi] FROM Siparis S JOIN Musteri M ON S.musteri_id = M.id
GROUP BY M.id, M.ad, M.soyad
ORDER BY [Siparis Sayisi] DESC;

-- En çok satılan ürünler.
SELECT TOP 10 
    U.id, 
    U.ad, 
    COUNT(D.urun_id) AS [Satılma Sayısı]
FROM Siparis_Detay D
JOIN Urun U ON D.urun_id = U.id
GROUP BY U.id, U.ad
ORDER BY [Satılma Sayısı] DESC;
-- En yüksek cirosu olan satıcılar.urun ile satıcıyı,sd ile de urun join yapcamKategori
SELECT  TOP 5 
	st.ad as [Cirosu Yüksek Olan Saticilar],SUM(sd.adet * u.fiyat) AS [Toplam Ciro] FROM Urun U 
		JOIN Satici st ON u.satici_id=st.id
    	JOIN Siparis_Detay sd on u.id=sd.urun_id
    	GROUP by st.id, st.ad 
        ORDER by [Toplam Ciro] DESC;


--Aggregate & Group By:
--Şehirlere göre müşteri sayısı.
SELECT "sehir" , COUNT(sehir) FROM Musteri GROUP BY "sehir";
-- Kategori bazlı toplam satışlar.
SELECT U.kategori_id FROM Siparis S JOIN Urun U ON S.urun_id=U.id group by U.kategori_id;
-- Aylara göre sipariş sayısı.
SELECT datename(month,tarih) ,COUNT(id) as [Sipariş Sayısı] from Siparis GROUP BY "tarih";

--JOIN's 

SELECT (M.ad + M.soyad) as [Müşteri Ad],U.ad as [Ürün Ad] , St.ad as [Satici] FROM Siparis S
		JOIN Musteri M ON S.musteri_id=S.musteri_id
        JOIN Siparis_Detay D ON S.id=D.siparis_id
        JOIN Urun U ON D.urun_id=U.id
        JOIN Satici St on S.id =U.satici_id
        ORDER by S.id;
        
-- Hiç satılmamış ürünler.
--Tüm değelerdemon olduğu ürün tablosu esas tablo olarak,SP da yan tablo gibi düşünülebilir.Bu yüzden left
-- join ile yapacağım amacım left olan urun tablosunu esas tablo yapmak.from (left) ,join (right) oluyor
SELECT u.ad as [Satilmamis Urunler] FROM Urun u left JOIN Siparis_Detay sd ON u.id= sd.urun_id
WHERE sd.urun_id is null; 

--tablolar eşleşirken karşılıklı bağ kurma gibi oluyor.Zaten asıl tablo urun tablosu olduğundan orası null
-- olamıyor karşılıklı bağ kurduğu yerde karşılığı yoksa null oluyor.Bu yüzden diğer tablo is null olanı getir diyoruz.

-- Hiç sipariş vermemiş müşteriler.siraSiparis->müşteri var ,bir de Musteri lazım
SELECT (m.ad + ' ' + m.soyad) as [Siparis Vermeyen Müsteriler] from Musteri m
	LEFT JOIN Siparis s on m.id=s.musteri_id WHERE s.musteri_id is null;

--İleri Seviye(Opsiyoneller)
/*1.
Siparis_Detay-ürun
ürün- Kategori

*/

 SELECT TOP 3 
 	k.ad as [En Çok Kazanç Sağlayan Kategori],sum(sd.adet*u.fiyat) as [Tutar] from Urun u 
 	JOIN Siparis_Detay sd ON u.id =sd.urun_id
    JOIN Kategori k on u.kategori_id=k.id
    GROUP BY k.ad
    ORDER by [Tutar] DESC;
    
/*
2-- Ortalama sipariş tutarını geçen siparişleri bul.

*/
SELECT (m.ad + ' '+ m.soyad + ' '+ 'Kişisinin Siparisi')as [Ortalama Siparis Tutarını Geçen Siparişler]
,sp.toplam_tutar as [Toplam Tutar] FROM Siparis sp  
	JOIN Musteri m on sp.musteri_id=m.id
    WHERE sp.toplam_tutar > (
    SELECT AVG(toplam_tutar) 
    FROM Siparis);
    
/*
3- En az bir kez elektronik ürün satın alan müşteriler.
Siparis - müsteri
Siparis - siSiparis_Detay
Siparis_Detay - ürün 
ürün-Kategori
*/

SELECT (Musteri.ad + ' '+ Musteri.soyad)as [En az bir kez elektronik ürün satın alan müşteriler],sum(Siparis_Detay.adet) as [Miktar] 
FROM Siparis 
	JOIN Musteri on Siparis.musteri_id=Musteri.id
    JOIN Siparis_Detay on Siparis.id=Siparis_Detay.siparis_id
    JOIN Urun on Siparis_Detay.urun_id=Urun.id
    JOIN Kategori on Kategori.id=Urun.kategori_id
    WHERE Kategori.id=2
    GROUP by Musteri.id, Musteri.ad, Musteri.soyad;
    
    
  
 





        

