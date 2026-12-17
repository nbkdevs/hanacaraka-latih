# hanacaraka-latih

Kartu hafalan dan kuis untuk menghafal **20 aksara Hanacaraka** (aksara nglegena Aksara Jawa) dari Ruby atau baris perintah. Tanpa dependensi, jalan offline, dan mengingat kemajuan belajar dengan sistem pengulangan berjenjang (kotak Leitner).

```
Baris 1: ꦲ ha  ꦤ na  ꦕ ca  ꦫ ra  ꦏ ka
Baris 2: ꦢ da  ꦠ ta  ꦱ sa  ꦮ wa  ꦭ la
Baris 3: ꦥ pa  ꦝ dha  ꦗ ja  ꦪ ya  ꦚ nya
Baris 4: ꦩ ma  ꦒ ga  ꦧ ba  ꦛ tha  ꦔ nga
```

Panduan lengkap termasuk [urutan Hanacaraka](https://alihaksarajawa.id/blog/hanacaraka/), cara membaca tiap aksara, dan latihan menulis tersedia di artikel [Hanacaraka](https://alihaksarajawa.id/blog/hanacaraka/).

## Pasang

```sh
gem install hanacaraka-latih
```

Butuh Ruby 3.0 atau lebih baru. Agar aksara tampil benar di terminal, pakai font yang mendukung Aksara Jawa (misalnya Noto Sans Javanese).

## Baris perintah

```sh
hanacaraka-latih baris              # empat baris Hanacaraka
hanacaraka-latih arti               # arti tiap baris menurut dua rumusan populer
hanacaraka-latih kartu --baris 3    # kartu hafalan baris ketiga
hanacaraka-latih cari dha           # cari dari bunyi, huruf aksara, atau nomor urut (1-20)
hanacaraka-latih sandhangan         # tanda vokal dan penutup utama
hanacaraka-latih kuis -n 10         # kuis: lihat aksara, jawab bunyi Latin
hanacaraka-latih kuis --arah latin  # kuis terbalik: lihat Latin, tulis aksaranya
hanacaraka-latih latih              # latihan berjenjang; kemajuan disimpan di ~/.hanacaraka-latih.json
hanacaraka-latih statistik          # jumlah aksara di tiap kotak Leitner
```

Mode `latih` memakai kotak Leitner sederhana: jawaban benar naik ke kotak berikutnya (diulang setelah 1, 3, 7, lalu 14 hari), jawaban salah kembali ke kotak pertama. Lokasi berkas kemajuan dapat diubah dengan `--berkas` atau variabel `HANACARAKA_LATIH_DATA`. Berkas kemajuan memakai format JSON yang sama dengan paket Python `hanacaraka-latih`, jadi kemajuan bisa dipakai bergantian.

## Dari Ruby

```ruby
require "hanacaraka_latih"

HanacarakaLatih.cari("nya")
# => { aksara: "ꦚ", latin: "nya", kode: "U+A99A", baris: 3, urutan: 5, nomor: 15 }

HanacarakaLatih::AKSARA.map { |a| a[:aksara] }.join   # ꦲꦤꦕꦫꦏꦢꦠꦱꦮꦭꦥꦝꦗꦪꦚꦩꦒꦧꦛꦔ

kuis = HanacarakaLatih::Kuis.new(5, arah: :aksara, seed: 1)
until kuis.selesai?
  soal = kuis.soal_sekarang
  kuis.jawab(gets.chomp) && puts("Benar")
  puts soal[:tanya]
end
puts kuis.skor   # { benar: ..., total: 5, persen: ... }
```

| Metode | Kegunaan |
|---|---|
| `HanacarakaLatih::AKSARA`, `BARIS` | data 20 aksara dan empat baris |
| `HanacarakaLatih.cari(kunci)` | cari dari bunyi Latin, huruf aksara, atau nomor 1–20 |
| `HanacarakaLatih::KuisSoal.buat_soal` | daftar soal kuis dengan benih acak |
| `HanacarakaLatih::Kuis` | sesi kuis dengan skor |
| `HanacarakaLatih::Leitner` | jadwal pengulangan dan berkas kemajuan |
| `HanacarakaLatih::ARTI_BARIS`, `SANDHANGAN` | arti baris dan tanda sandhangan utama |

## Arti empat baris

Empat baris Hanacaraka sering diceritakan lewat legenda Aji Saka. Rumusan artinya berbeda antarsumber, jadi perintah `arti` menampilkan dua rumusan populer (DetikJateng dan Good News from Indonesia) berdampingan. Anggap keduanya sebagai tafsiran bacaan, bukan terjemahan baku satu naskah.

## Tes

```sh
ruby -Ilib test/test_hanacaraka_latih.rb
```

## Lisensi

MIT. Dibuat oleh Alih Aksara Jawa. Kontak: nbkdevs@gmail.com.
