-- Buat schema & tabel 

-- Buat tabel raw
DROP TABLE IF EXISTS public.mie_sedap_raw;
CREATE TABLE public.mie_sedap_raw (
  nama_produk TEXT,
  penjual     TEXT,
  harga_idr   TEXT,
  terjual     TEXT,
  rating      TEXT
);

-- cek tabel raw
SELECT COUNT(*) AS baris_raw FROM public.mie_sedap_raw;
SELECT * FROM public.mie_sedap_raw LIMIT 60;

-- Buat tabel final
DROP TABLE IF EXISTS public.mie_sedap;
CREATE TABLE public.mie_sedap (
  id          SERIAL PRIMARY KEY,
  nama_produk TEXT        NOT NULL,
  penjual     TEXT        NOT NULL,
  harga_idr   INTEGER     NOT NULL,
  terjual     INTEGER     NOT NULL,
  rating      NUMERIC(3,1)   -- bisa NULL kalau ada yang kosong
);

-- Masukkan data dari raw ke final
INSERT INTO public.mie_sedap (nama_produk, penjual, harga_idr, terjual, rating)
SELECT
  TRIM(nama_produk),
  TRIM(penjual),
  NULLIF(TRIM(harga_idr), '')::INT,
  NULLIF(TRIM(terjual), '')::INT,
  NULLIF(REPLACE(TRIM(COALESCE(rating, '')), ',', '.'), '')::NUMERIC(3,1)
FROM public.mie_sedap_raw;

-- Hasil dari tabel final
SELECT COUNT(*) AS baris_final FROM public.mie_sedap;
SELECT * FROM public.mie_sedap LIMIT 60;

-- Contoh termurah
SELECT * FROM public.mie_sedap
ORDER BY harga_idr ASC
LIMIT 10;

-- Penjual dengan total terbanyak terjual
SELECT penjual, SUM(terjual) AS total_terjual
FROM public.mie_sedap
GROUP BY penjual
ORDER BY total_terjual DESC
LIMIT 10;

