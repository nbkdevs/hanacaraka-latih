# hanacaraka-latih

Kartu hafalan dan kuis untuk menghafal **20 aksara Hanacaraka** (aksara nglegena Aksara Jawa) dari Python atau baris perintah. Tanpa dependensi, jalan offline, dan mengingat kemajuan belajar Anda dengan sistem pengulangan berjenjang.

Dibuat oleh [Alih Aksara Jawa](https://alihaksarajawa.id/), situs konverter dan panduan Aksara Jawa berbahasa Indonesia.

```
Baris 1: ꦲ ha  ꦤ na  ꦕ ca  ꦫ ra  ꦏ ka
Baris 2: ꦢ da  ꦠ ta  ꦱ sa  ꦮ wa  ꦭ la
Baris 3: ꦥ pa  ꦝ dha  ꦗ ja  ꦪ ya  ꦚ nya
Baris 4: ꦩ ma  ꦒ ga  ꦧ ba  ꦛ tha  ꦔ nga
```

## Pasang

```bash
pip install hanacaraka-latih
```

Butuh Python 3.8 atau lebih baru. Agar aksara tampil benar di terminal, pakai font yang mendukung Aksara Jawa (misalnya Noto Sans Javanese).

Halaman paket: [hanacaraka-latih di PyPI](https://pypi.org/project/hanacaraka-latih/). Versi Ruby (gem) tersedia di [RubyGems](https://rubygems.org/gems/hanacaraka-latih).

## Baris perintah

```bash
hanacaraka-latih baris            # empat baris Hanacaraka
hanacaraka-latih arti             # arti tiap baris menurut dua rumusan populer
hanacaraka-latih kartu --baris 3  # kartu hafalan baris ketiga
hanacaraka-latih cari dha         # cari dari bunyi, huruf aksara, atau nomor urut (1-20)
hanacaraka-latih sandhangan       # tanda vokal dan penutup utama
hanacaraka-latih kuis -n 10       # kuis: lihat aksara, jawab bunyi Latin
hanacaraka-latih kuis --arah latin  # kuis terbalik: lihat Latin, jawab aksaranya
hanacaraka-latih latih            # latihan berjenjang; kemajuan disimpan di ~/.hanacaraka-latih.json
```

Mode `latih` memakai kotak Leitner sederhana: jawaban benar naik ke kotak berikutnya (diulang setelah 1, 3, 7, lalu 14 hari), jawaban salah kembali ke kotak pertama. Lokasi berkas kemajuan dapat diubah dengan `--berkas` atau variabel `HANACARAKA_LATIH_DATA`.

## Dari Python

```python
from hanacaraka_latih import AKSARA, Kuis, cari

cari("nya")        # {'aksara': 'ꦚ', 'latin': 'nya', 'kode': 'U+A99A', 'baris': 3, 'urutan': 5}

kuis = Kuis(jumlah=5, arah="aksara", seed=1)
while kuis.soal_sekarang():
    soal = kuis.soal_sekarang()
    kuis.jawab(input(soal["tanya"] + " ? "))
print(kuis.skor())
```

## Soal arti baris

Empat baris Hanacaraka sering diceritakan lewat legenda Aji Saka. Rumusan artinya berbeda antarsumber, jadi perintah `arti` menampilkan dua rumusan populer (DetikJateng dan Good News from Indonesia) berdampingan. Anggap keduanya sebagai tafsiran bacaan, bukan terjemahan baku satu naskah. Penjelasan lengkap ada di artikel [Hanacaraka](https://alihaksarajawa.id/blog/hanacaraka/).

## Tes

```bash
python -m unittest discover -s tests
```

## Lisensi

MIT. Dibuat oleh Alih Aksara Jawa.
