--- ÜRÜN FÝYATINA ZAM YAPMA

UPDATE u
SET u.fiyat = ROUND(u.fiyat * 1.15, 2)
FROM Urun u
JOIN Kategori k ON u.kategori_id = k.kategori_id
WHERE k.ad = 'Elektronik';

-- STOK DÜÞÜRME ( SATIÞTAN SONRA)

UPDATE Urun
SET stok = GREATEST(stok - 25, 0)
WHERE urun_id = 100;

--EN ÇOK SÝPARÝÞ VEREN BEÞ MÜÞTERÝYÝ BULMAK

SELECT TOP 5
    m.musteri_id,
    m.ad,
    m.soyad,
    COUNT(s.siparis_id) AS siparis_sayisi
FROM Musteri m
JOIN Siparis s ON s.musteri_id = m.musteri_id
GROUP BY m.musteri_id, m.ad, m.soyad
ORDER BY siparis_sayisi DESC, m.musteri_id;

--EN ÇOK SATILAN ÜRÜNLER ( ADET BAZLI TOP 10)

SELECT TOP 10
    u.urun_id,
    u.ad AS urun_adi,
    SUM(sd.adet) AS toplam_adet
FROM Urun u
JOIN Siparis_Detay sd ON sd.urun_id = u.urun_id
GROUP BY u.urun_id, u.ad
ORDER BY toplam_adet DESC;

-- En yüksek cirosu olan satýcýlar (TOP 10)


SELECT TOP 10
    sa.satici_id,
    sa.ad AS satici_adi,
    SUM(sd.adet * sd.fiyat) AS ciro
FROM Satici sa
JOIN Urun u ON u.satici_id = sa.satici_id
JOIN Siparis_Detay sd ON sd.urun_id = u.urun_id
GROUP BY sa.satici_id, sa.ad
ORDER BY ciro DESC;

-- AGGREGATE & GROUP BY

--Þehirlere göre müþteri sayýsý

SELECT m.sehir, COUNT(*) AS musteri_sayisi
FROM Musteri m
GROUP BY m.sehir
ORDER BY musteri_sayisi DESC, m.sehir;

--Kategori bazlý toplam satýþlar (tutar)

SELECT k.kategori_id, k.ad AS kategori_adi,
       SUM(sd.adet * sd.fiyat) AS toplam_satis_tutari
FROM Kategori k
JOIN Urun u          ON u.kategori_id = k.kategori_id
JOIN Siparis_Detay sd ON sd.urun_id   = u.urun_id
GROUP BY k.kategori_id, k.ad
ORDER BY toplam_satis_tutari DESC;

--Aylara göre sipariþ sayýsý

SELECT DATE_FORMAT(s.tarih, '%Y-%m') AS ay, COUNT(*) AS siparis_sayisi
FROM Siparis s
GROUP BY ay
ORDER BY ay;

--JOIN’ler

--Sipariþ + müþteri + ürün + satýcý bilgisi (satýr bazýnda)

SELECT TOP 50
    s.siparis_id,
    s.tarih,
    m.musteri_id,
    CONCAT(m.ad, ' ', m.soyad) AS musteri_ad,
    u.urun_id,
    u.ad AS urun_adi,
    sa.satici_id,
    sa.ad AS satici_adi,
    sd.adet,
    sd.fiyat,
    (sd.adet * sd.fiyat) AS satir_tutar
FROM Siparis s
JOIN Musteri m ON m.musteri_id = s.musteri_id
JOIN Siparis_Detay sd ON sd.siparis_id = s.siparis_id
JOIN Urun u ON u.urun_id = sd.urun_id
JOIN Satici sa ON sa.satici_id = u.satici_id
ORDER BY s.siparis_id, u.urun_id;

--Hiç satýlmamýþ ürünler

SELECT u.urun_id, u.ad AS urun_adi
FROM Urun u
LEFT JOIN Siparis_Detay sd ON sd.urun_id = u.urun_id
WHERE sd.urun_id IS NULL;

--Hiç sipariþ vermemiþ müþteriler

SELECT m.musteri_id, m.ad, m.soyad
FROM Musteri m
LEFT JOIN Siparis s ON s.musteri_id = m.musteri_id
WHERE s.siparis_id IS NULL;

--ÝLERÝ SEVÝYE GÖREVLER

--En çok kazanç saðlayan ilk 3 kategori

SELECT TOP 3
    k.kategori_id,
    k.ad AS kategori_adi,
    SUM(sd.adet * sd.fiyat) AS ciro
FROM Kategori k
JOIN Urun u ON u.kategori_id = k.kategori_id
JOIN Siparis_Detay sd ON sd.urun_id = u.urun_id
GROUP BY k.kategori_id, k.ad
ORDER BY ciro DESC;

--Ortalama sipariþ tutarýný geçen sipariþler

SELECT s.siparis_id, s.musteri_id, s.toplam_tutar, s.tarih
FROM Siparis s
WHERE s.toplam_tutar > (SELECT AVG(toplam_tutar) FROM Siparis)
ORDER BY s.toplam_tutar DESC;

--En az bir kez Elektronik ürün alan müþteriler (distinct)

SELECT DISTINCT m.musteri_id, m.ad, m.soyad
FROM Musteri m
JOIN Siparis s        ON s.musteri_id = m.musteri_id
JOIN Siparis_Detay sd ON sd.siparis_id = s.siparis_id
JOIN Urun u           ON u.urun_id     = sd.urun_id
JOIN Kategori k       ON k.kategori_id = u.kategori_id
WHERE k.ad = 'Elektronik'
ORDER BY m.musteri_id;

--Ortalama Sipariþ Sayýsýndan Fazla Sipariþi Olan Müþteriler

SELECT m.musteri_id, m.ad, m.soyad, COUNT(s.siparis_id) AS siparis_sayisi
FROM Musteri m
JOIN Siparis s ON s.musteri_id = m.musteri_id
GROUP BY m.musteri_id, m.ad, m.soyad
HAVING COUNT(s.siparis_id) > (
    SELECT AVG(say) 
    FROM (
        SELECT COUNT(*) AS say
        FROM Siparis
        GROUP BY musteri_id
    ) t
)
ORDER BY siparis_sayisi DESC;

--Kategori Bazlý Toplam Satýþ > 500.000 TL

SELECT k.kategori_id, k.ad AS kategori_adi, SUM(sd.fiyat * sd.adet) AS toplam_satis
FROM Kategori k
JOIN Urun u ON k.kategori_id = u.kategori_id
JOIN Siparis_Detay sd ON sd.urun_id = u.urun_id
GROUP BY k.kategori_id, k.ad
HAVING SUM(sd.fiyat * sd.adet) > 500000
ORDER BY toplam_satis DESC;

--Aylýk Ortalama Sipariþ Tutarý 1000 TL’den Fazla Olan Aylar


SELECT DATE_FORMAT(s.tarih, '%Y-%m') AS ay, AVG(s.toplam_tutar) AS ortalama_tutar, COUNT(*) AS siparis_sayisi
FROM Siparis s
GROUP BY DATE_FORMAT(s.tarih, '%Y-%m')
HAVING AVG(s.toplam_tutar) > 1000
ORDER BY ay;