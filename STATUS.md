# STATUS alihaksarajawa.id softrank
Sheet: https://docs.google.com/spreadsheets/d/1FmeV4d5lJ4V8EcWGSosv0CQSXUEt5xA-fs2I2qOygkE
Rencana: PLAN.md. Diperbarui 14 Des 2026 (tangkap hari 2–4). Rencana diperbarui 11 Des: pembagian: 39 beranda, 22 halaman dalam, 1 halaman privasi (Edge) (diperbarui 11 Des 3:50 PM).

## 12 Des 2026 (Hari 1)
- Dibangun: ekstensi Keyboard Aksara Jawa (Edge/Chrome + Firefox) dan tema Chrome Batik (keyboard-aksara-jawa/release, store/).
- Mozilla Addons (baris 3): DIKIRIM, Pending Review. https://addons.mozilla.org/en-US/addon/keyboard-aksara-jawa/ (belum diverifikasi rel; hanya kolom support URL).
- Chrome Web Store tema Batik (baris 4): LIVE (dicek 14 Des 2026, halaman publik berjudul "Batik", Homepage https://alihaksarajawa.id/). https://chromewebstore.google.com/detail/dnklmkihfgenmcmpbpofaldkdfglgika
- Edge Add-ons (baris 2): TERTUNDA, partner.microsoft.com tidak terjangkau dari browser box (ERR_FAILED); perlu dicoba lagi.

## 14 Des 2026 (Senin): mengejar hari 2–4 (rutin 13 dan 14 Des tidak jalan)
Dicek ulang: Mozilla baris 3 masih Pending Review (API AMO 401 = ada tetapi belum publik). CWS baris 4 sudah LIVE.

Hari 3 (dikerjakan penuh):
- npm `alih-aksara-jawa` 1.0.0 LIVE https://www.npmjs.com/package/alih-aksara-jawa (baris 18; homepage = beranda).
- PyPI `hanacaraka-latih` 1.0.0 LIVE https://pypi.org/project/hanacaraka-latih/ (baris 19; Homepage project_urls = beranda).
- GitHub nbkdevs/hanacaraka-latih LIVE https://github.com/nbkdevs/hanacaraka-latih (baris 20; homepage = /blog/hanacaraka/).

Hari 2 (sebagian):
- GitHub nbkdevs/alih-aksara-jawa LIVE https://github.com/nbkdevs/alih-aksara-jawa (baris 17).
- Aplikasi Android (Flutter) dibangun, diuji (15 tes), APK dan AAB ditandatangani: keyboard-aksara-jawa/release/. KIT AMAZON siap (store/listing-amazon.md), butuh peramban masuk (baris 5–15).
- Tema Firefox Batik dibangun dan lolos web-ext lint: release/batik-firefox-theme-1.0.0.zip. KIT AMO siap (store/listing-amo-theme.md), butuh peramban masuk (baris 16).

Hari 4 (dikerjakan lebih awal):
- Docker Hub iamnazzal/keyboard-aksara-jawa (amd64+arm64, repo publik, README beranda) LIVE https://hub.docker.com/r/iamnazzal/keyboard-aksara-jawa (baris 21).
- HF Space iamnazzal/keyboard-aksara-jawa LIVE https://huggingface.co/spaces/iamnazzal/keyboard-aksara-jawa (baris 22). rel tautan README = nofollow (diverifikasi), jadi kolom Link Type diubah ke Nofollow.
- GitHub nbkdevs/keyboard-aksara-jawa LIVE https://github.com/nbkdevs/keyboard-aksara-jawa (baris 23).
- Mirror otomatis: jsDelivr LIVE (rel nofollow, homepage terbaca) baris 24. UNPKG (500 saat dicek), npmmirror (sinkron masih 0.0.0-stage, sync diminta), Yarn dan PyPI Stats belum menampilkan tautan: Pending Review, cek ulang besok.

## 14 Des 2026, 3:10 PM PKT: pengajuan peramban
- Firefox AMO tema "Batik" (baris 16): Awaiting Review (Pending Review). https://addons.mozilla.org/en-US/firefox/addon/batik-aksara-jawa/ . Homepage dan support: https://alihaksarajawa.id/. Lisensi CC BY 4.0 (AMO tidak menyediakan MIT untuk tema). Tanpa tag.
- Amazon Appstore "Keyboard Aksara Jawa" (baris 5–15, 11 pasar): dikirim 14 Des 2026 3:10 PM PKT. App ID amzn1.devportal.mobileapp.e448ba31af7c48df8027fcc75d9c8b3c. Semua 11 baris Pending Review; Item URL "ASIN pending" (satu pengajuan untuk semua pasar). Kolom situs/dukungan: https://alihaksarajawa.id/. Listing bahasa Inggris (konsol tidak menyediakan bahasa Indonesia); kategori Education.
- Edge Add-ons (baris 2): masih tertunda.

## 15 Des 2026 (Selasa, Hari 4): pengecekan ulang
Hari 4 sudah dikerjakan lebih awal (baris 21-24). Hari ini hanya cek ulang:
- Mozilla Addons ekstensi (baris 3) dan tema Batik (baris 16): LIVE (API AMO publik 200; homepage alihaksarajawa.id). rel tidak terlihat di HTML statis (render klien); tetap Nofollow sesuai rencana.
- PyPI Stats (baris 28): LIVE, tautan https://alihaksarajawa.id/ tanpa rel (Dofollow).
- UNPKG (25): URL hanya di package.json, tidak ada tautan klik: Pending Review. npmmirror (26): masih 0.0.0-stage. Yarn (27): tidak ada tautan. Tetap Pending Review.
- Edge (2): masih tertunda; Amazon (5-15): masih Pending Review.

## 16 Des 2026 (Rabu, Hari 5)
Dibangun: repo nbkdevs/aksara-jawa-nama (crate Rust di crates/, paket PHP di php/ + composer.json di root). Tes: cargo test 12 tes integrasi + 1 doctest lulus; tes PHP 41 lulus; keluaran Rust dan PHP identik pada 2.604 nama acak × 6 kombinasi opsi; cargo package + cargo publish --dry-run OK; composer validate --strict OK.

- crates.io `aksara-jawa-nama` 1.0.0 (baris 29): LIVE https://crates.io/crates/aksara-jawa-nama . Homepage field (URL polos) tanpa rel = Dofollow; tautan README "Aksara Jawa nama" rel="nofollow noopener noreferrer". Target /aksara-jawa-nama/ sesuai rencana.
- Packagist `alihaksarajawa/aksara-jawa-nama` (baris 30): LIVE https://packagist.org/packages/alihaksarajawa/aksara-jawa-nama (dikirim 16 Des via sesi peramban nbkdevs, v1.0.0 sudah dirayapi). "Homepage", penulis "Alih Aksara Jawa" dan README "nama dalam Aksara Jawa" → /aksara-jawa-nama/, semua rel="nofollow ... ugc" (Nofollow). Packagist menandai "Language: Rust" karena repo juga berisi crate Rust; tidak masalah. Edge Add-ons (baris 2): partner.microsoft.com masih tidak terjangkau dari box (curl 000), tetap belum dikirim.
- GitHub nbkdevs/aksara-jawa-nama (baris 31): LIVE https://github.com/nbkdevs/aksara-jawa-nama . README "Aksara Jawa nama" dan "nama dalam Aksara Jawa" + homepage repo, semua rel nofollow, target /aksara-jawa-nama/.
- Socket.dev (baris 32): LIVE https://socket.dev/npm/package/alih-aksara-jawa (README npm tampil, ada tautan "Aksara Jawa" ke beranda). rel tidak bisa dibaca dari box (tantangan Cloudflare); tetap Nofollow sesuai rencana/pengamatan proyek sebelumnya.
- deps.dev (baris 33): LIVE https://deps.dev/npm/alih-aksara-jawa . Homepage "https://alihaksarajawa.id/" rel="nofollow noopener noreferrer" (Nofollow).
- Ecosyste.ms Packages (baris 34): LIVE https://packages.ecosyste.ms/registries/npmjs.org/packages/alih-aksara-jawa . "Homepage" → beranda, rel="nofollow" → kolom Link Type diubah ke Nofollow (rencana Dofollow).
- Safety DB (baris 35): LIVE https://getsafety.com/packages/pypi/hanacaraka-latih (dari data.safetycli.com). "Package homepage" → beranda, rel="noopener noreferrer" (Dofollow).
- docs.rs (baris 36): LIVE https://docs.rs/crate/aksara-jawa-nama/latest . "Homepage" dan README "Aksara Jawa nama" → /aksara-jawa-nama/, tanpa rel (Dofollow).

Cek ulang sisa hari sebelumnya:
- UNPKG (baris 25): LIVE https://app.unpkg.com/alih-aksara-jawa@1.0.0 . Tautan situs "alihaksarajawa.id" → beranda, tanpa rel (Dofollow).
- Yarn (baris 27): LIVE https://yarnpkg.com/package?name=alih-aksara-jawa . "Website" (rel noopener noreferrer) dan README "Aksara Jawa" / "alihaksarajawa.id" / "panduan Aksara Jawa" tanpa rel → beranda (Dofollow).
- npmmirror (baris 26): masih 0.0.0-stage, tanpa tautan. Tetap Pending Review.
- Edge Add-ons (baris 2): pencarian Edge Add-ons "Keyboard Aksara Jawa" tidak menemukan ekstensi kita (belum dikirim). Masih tertunda.
- Amazon Appstore (baris 5–15): pencarian "Keyboard Aksara Jawa" di amazon.com, .it, .de, .es, .co.jp, .ca, .com.br, .com.mx, .com.au tidak menemukan aplikasi kita; .co.uk dan .fr memberi halaman galat/kosong. Tetap Pending Review.
- AMO baris 3 dan 16: tetap LIVE (API publik 200), tidak berubah.

## 17 Des 2026 (Kamis, Hari 6)
Dibangun: gem Ruby `hanacaraka-latih` (hanacaraka-latih/gem/: pustaka + CLI, perintah baris/arti/kartu/sandhangan/cari/kuis/latih/statistik), paket NuGet `AlihAksaraJawa.Nama` (aksara-jawa-nama/nuget/: pustaka net8.0 + netstandard2.0, CLI, tes), skill ClawHub `hanacaraka-latih` (hanacaraka-latih/clawhub/). Tes: gem 17 tes / 145 assertion lulus, `gem build` + pemasangan lokal OK; NuGet 13 tes xunit lulus, keluaran C# identik dengan crate Rust pada 4.016 nama × 16 kombinasi opsi (termasuk bagian, suku kata, catatan), keluaran CLI C# sama dengan CLI Rust; frontmatter SKILL.md valid (YAML). Sebelum terbit dicek: belum ada gem/paket/skill dengan nama tersebut (tidak ada duplikat).

- RubyGems `hanacaraka-latih` 1.0.0 (baris 37): LIVE https://rubygems.org/gems/hanacaraka-latih (diterbitkan 17 Des 10:53 PKT; satu kali percobaan dengan kode OTP tersimpan GEM_OTP berhasil, MFA aktif). Tautan "Homepage" (label kolom homepage) → /blog/hanacaraka/, rel="nofollow" (Nofollow). Halaman RubyGems saat ini tidak menampilkan README gem, jadi anchor README "urutan Hanacaraka" tidak tampil di RubyGems.
- NuGet `AlihAksaraJawa.Nama` 1.0.0 (baris 38): LIVE https://www.nuget.org/packages/AlihAksaraJawa.Nama (kunci API diterima). "Project website" rel="nofollow" dan README "https://alihaksarajawa.id/" rel="noopener noreferrer nofollow" → beranda (Nofollow).
- ClawHub skill `hanacaraka-latih` 1.0.0 (baris 39): LIVE https://clawhub.ai/nbkdevs/skills/hanacaraka-latih (awalnya pending.publication, lalu publik; moderasi CLEAN). README "Aksara Jawa" → beranda, tanpa rel (Dofollow). Homepage frontmatter = beranda (metadata). ClawHub melisensikan ulang skill sebagai MIT-0.
- RubyDoc.info (baris 40): belum terindeks (404). Pending Review, cek ulang besok.
- lib.rs (baris 41): LIVE https://lib.rs/crates/aksara-jawa-nama . README "Aksara Jawa nama" rel="noopener ugc nofollow" dan "Home (alihaksarajawa.id)" rel="nofollow ugc" → /aksara-jawa-nama/ (Nofollow).

Cek ulang sisa hari sebelumnya:
- npmmirror (baris 26): masih 0.0.0-stage (placeholder), tanpa tautan. Tetap Pending Review.
- Edge Add-ons (baris 2): curl ke partner.microsoft.com/dashboard = 000 karena galat sertifikat TLS di box ("unable to get local issuer certificate"); dengan verifikasi dimatikan server menjawab 301, jadi server terjangkau tetapi rantainya tidak bisa diverifikasi box. Headless Chrome tidak memuat halaman (timeout, DOM kosong). Pencarian Edge Add-ons "Keyboard Aksara Jawa": 5 hasil, tidak ada ekstensi kita. Masih belum dikirim.
- Amazon Appstore (baris 5–15): pencarian "Keyboard Aksara Jawa" di 11 pasar (curl + render headless Chrome untuk .com, .ca, .com.mx, .com.br, .co.uk, .fr) tidak menemukan aplikasi kita. Tetap Pending Review.
- Socket.dev (baris 32): masih tantangan Cloudflare (curl 403, headless Chrome "Just a moment..."), rel belum bisa dibaca. Tetap Live, Nofollow sesuai rencana.
- Tidak ada baris Pending Review lain di sheet.
- Edge Add-ons (baris 2, sisa Hari 1): DIKIRIM 17 Des 2026 ~11:10 PKT lewat peramban box (Partner Center kini terbuka dan sudah masuk). Status "In review" (Microsoft: hingga 7 hari kerja). Product ID f86913ce-165f-4659-92db-560827a24ea2, Store ID 0RDCKBZ6WVRS, CRX ID gmbepbleocngenbjaahmppinnhlcjana. Kebijakan privasi: https://alihaksarajawa.id/kebijakan-privasi/ (satu-satunya tautan situs publik); situs/dukungan: https://alihaksarajawa.id/blog/keyboard-aksara-jawa/ (tidak publik). Deskripsi bahasa Indonesia tanpa URL; bahasa listing English (United States) karena dasbor tidak mengizinkan menambah bahasa. Sheet baris 2: Item URL "Store ID 0RDCKBZ6WVRS (belum publik)", Status Pending Review.

## 18 Des 2026 (Jumat, Hari 7)
Dibangun: paket Dart `keyboard_aksara_jawa` (keyboard-aksara-jawa/dart/: tata letak 5 kelompok/98 tombol, utilitas sisip/tekan tombol/mode pasangan/hapus satu titik kode/hapus gugus aksara, pemeriksaan blok U+A980–U+A9DF, alih aksara Latin→Jawa dengan opsi murda dan swara, CLI `tata`/`ketik`/`alih`/`kode`/`hapus`), Space statis konverter iamnazzal/alih-aksara-jawa (alih-aksara-jawa/space/: UI sendiri, pustaka alih.js dari src pustaka JS kita), Cek Font Aksara Jawa (font-aksara-jawa/html/cek-font-aksara-jawa.html, satu berkas, dengan font pembanding buatan sendiri dari tools/buat_font_pembanding.py). Tes: `dart analyze` bersih, `dart test` 22 tes lulus, keluaran `keAksara` Dart identik dengan pustaka JS pada 813 baris × 4 kombinasi opsi, `dart pub publish --dry-run` 0 peringatan; Space dan berkas HTML dibuka di headless Chrome: aksara Jawa tampil (font Noto Sans Javanese termuat), konversi dua arah dan tombol tukar benar; pemeriksa font: Noto Sans Javanese 91/91 didukung (juga saat dibuka dari berkas .ttf), Noto Sans/Arial/sans-serif 0/91. Semua tautan situs dicek terhadap tabel Hari 7.

- pub.dev `keyboard_aksara_jawa` 1.0.0 (baris 42): LIVE https://pub.dev/packages/keyboard_aksara_jawa (diterbitkan 18 Des ~10:54 PKT dari CLI; kredensial pub tersimpan masih berlaku, tanpa login interaktif). README "mengetik Aksara Jawa" dan "Homepage" → /blog/keyboard-aksara-jawa/, semua rel="ugc" (Nofollow).
- HF Space iamnazzal/alih-aksara-jawa (baris 43): LIVE https://huggingface.co/spaces/iamnazzal/alih-aksara-jawa (publik). 401 pada curl anonim sebelum dibuat = Space belum ada (dengan token: 404 "Repository not found"; tidak muncul di daftar Space iamnazzal). Tautan di aplikasi Space "Aksara Jawa" → beranda, tanpa rel (Dofollow). Catatan: README Space hanya tampil di halaman berkas .../blob/main/README.md dengan rel="nofollow" (sama seperti Space keyboard); yang tampil di halaman Space adalah aplikasi.
- HTML cek-font-aksara-jawa.html (baris 44): LIVE sebagai aset rilis v1.0.0 https://github.com/nbkdevs/font-aksara-jawa/releases/tag/v1.0.0 (aset diunduh dan identik dengan berkas lokal). Di dalam berkas: "Font Aksara Jawa" → /blog/font-aksara-jawa/, tanpa rel (Dofollow), jadi kolom Link Type diubah ke Dofollow (rencana Nofollow). Halaman rilis GitHub sendiri tidak memuat tautan situs; GitHub menyajikan aset sebagai unduhan (attachment).
- GitHub nbkdevs/font-aksara-jawa (baris 45): LIVE https://github.com/nbkdevs/font-aksara-jawa (publik, homepage repo = /blog/font-aksara-jawa/). README "Font Aksara Jawa" rel="nofollow" dan homepage repo rel="noopener noreferrer nofollow" → /blog/font-aksara-jawa/ (Nofollow). Perubahan lokal yang belum di-commit pada BRAND.md/README.md (yang menulis homepage = beranda) dibuang; dipakai tabel Hari 7.
- Ruby Toolbox (baris 46): belum ada (404 di /projects/hanacaraka-latih, pencarian tidak menemukan gem). Pending Review, cek ulang besok.

Cek ulang sisa hari sebelumnya:
- Edge Add-ons (baris 2): LIVE. URL dengan Store ID (…/addons/detail/0RDCKBZ6WVRS) memberi 404, tetapi listing publik ada di https://microsoftedge.microsoft.com/addons/detail/keyboard-aksara-jawa/gmbepbleocngenbjaahmppinnhlcjana (CRX ID). Tautan "privacy policy" → /kebijakan-privasi/ rel="noopener noreferrer" (Dofollow). Selain itu nama pengembang "NBK Apps" tertaut ke /blog/keyboard-aksara-jawa/ tanpa rel (Dofollow) — tautan situs kedua yang ternyata tampil publik. Sheet: Item URL = URL listing, Status Live.
- RubyDoc.info (baris 40): sekarang HTTP 202 "Processing hanacaraka-latih-1.0.0" (sebelumnya 404), belum ada halaman/tautan. Tetap Pending Review.
- npmmirror (baris 26): masih 0.0.0-stage, tanpa tautan. Tetap Pending Review.
- Amazon Appstore (baris 5–15): pencarian "Keyboard Aksara Jawa" (kategori Appstore) di .com, .de, .it, .es, .co.jp, .ca, .com.br, .com.mx, .com.au tidak menemukan aplikasi kita; .co.uk (202/503) dan .fr (kosong) tidak memberi hasil pencarian. Tetap Pending Review. Perbaikan 1.0.1 (amazon-resubmit/) belum diunggah: konsol pengembang Amazon keluar sesi dan perlu kata sandi Nazzal. Tidak ada pengajuan ulang hari ini.
- Socket.dev (baris 32): kini terbaca dari box (curl 200). README "Aksara Jawa", "alihaksarajawa.id", "panduan Aksara Jawa" → beranda, rel="nofollow ugc noopener noreferrer" (Nofollow, sesuai sheet).


## 19 Des 2026 (Sabtu, Hari 8)
Hari 8 = baris 47–50. Semua persiapan CLI selesai; keempat item perlu sesi peramban yang sudah masuk (tidak ada token GitLab/Bitbucket/Context7/Peerlist di box). Tidak ada item Hari 9+ yang dikerjakan. Berkas kit: day8/ (mirrors/gitlab/README.md, mirrors/bitbucket/README.md, context7/llms.txt, context7/context7.json, gitlab.md, bitbucket.md, context7.md, peerlist.md, peerlist/*.png).

- GitLab mirror nbkdevs/alih-aksara-jawa (baris 47): BELUM DIBUAT, butuh peramban. API GitLab 404 (belum ada). README khusus mirror disiapkan: satu tautan situs "aksara Jawa online" → https://alihaksarajawa.id/. Pendekatan: impor dari GitHub, lalu ganti README.md hanya di GitLab (seperti bjs-menu 12 Des, commit "Edit README.md"); repo GitHub tidak diubah. Sheet tetap Planned.
- Bitbucket mirror nbkdevs/keyboard-aksara-jawa (baris 48): BELUM DIBUAT, butuh peramban. API Bitbucket 404 (belum ada). README khusus mirror: satu tautan situs "papan tombol Jawa" → https://alihaksarajawa.id/blog/keyboard-aksara-jawa/. Pendekatan sama (impor, lalu edit README hanya di Bitbucket; bjs/orefinder: "README.md edited online with Bitbucket"). Sheet tetap Planned.
- Context7 llms.txt repo font-aksara-jawa (baris 49): llms.txt (bahasa Indonesia, "Font Aksara Jawa" → /blog/font-aksara-jawa/) dan context7.json di-commit ke GitHub nbkdevs/font-aksara-jawa (942d41a); https://raw.githubusercontent.com/nbkdevs/font-aksara-jawa/master/llms.txt = 200. Pengiriman di context7.com/add-library butuh peramban. Halaman library belum ada (404). Catatan: dokumentasi Context7 menyebut dokumentasi yang sebagian besar bukan bahasa Inggris dilewati, jadi penguraian bisa gagal. Situs ternyata punya https://alihaksarajawa.id/llms.txt (belum terdaftar di Context7), tetapi baris ini meminta repo. Sheet tetap Planned.
- Peerlist proyek 'Keyboard Aksara Jawa' (baris 50): BELUM DIBUAT, butuh peramban. Profil https://peerlist.io/nbkdevs ada (5 proyek lama, belum ada Keyboard Aksara Jawa). Teks listing bahasa Indonesia + grafis (cover 1200x630, galeri 1270x760 ×3, logo) di day8/. Website = https://alihaksarajawa.id/ (URL polos). Sheet tetap Planned.

Cek ulang sisa hari sebelumnya:
- Ruby Toolbox (baris 46): LIVE https://www.ruby-toolbox.com/projects/hanacaraka-latih (sebelumnya 404). Tombol "Homepage" → /blog/hanacaraka/ tanpa rel (Dofollow). README yang ditampilkan adalah README root repo GitHub (bukan gem/README.md): "Hanacaraka" → /blog/hanacaraka/ rel="nofollow", dan "Alih Aksara Jawa" → beranda rel="nofollow" (tautan ke halaman lain, berasal dari README root). Kolom Link Type diubah Dofollow → Nofollow (anchor rencana "Hanacaraka" nofollow); Status Live.
- RubyDoc.info (baris 40): kembali HTTP 404 "We haven't generated any docs for hanacaraka-latih" (kemarin 202 Processing). Tetap Pending Review.
- npmmirror (baris 26): masih 0.0.0-stage. Sinkronisasi diminta lagi (PUT syncs → 201, state processing), tetap 0.0.0-stage setelah menunggu. Tetap Pending Review.
- Amazon Appstore (baris 5–15): pencarian "Keyboard Aksara Jawa" (kategori aplikasi) tidak menemukan aplikasi kita di .com, .de, .ca ("No results … in Apps & Games"), .it, .es, .co.jp, .com.mx, .com.br, .com.au; .co.uk lewat headless Chrome juga "No results"; .fr memberi halaman tantangan AWS WAF (202), tidak bisa dicek. Tetap Pending Review. Perbaikan 1.0.1 masih belum diunggah (konsol Amazon perlu kata sandi Nazzal); tidak dicoba.

### 19 Des 2026, siang: hasil peramban Hari 8
- GitLab mirror nbkdevs/alih-aksara-jawa (baris 47): LIVE https://gitlab.com/nbkdevs/alih-aksara-jawa (publik, impor dari GitHub; README khusus mirror di-commit hanya di GitLab, commit e8a1e6c4; repo GitHub tidak diubah). README "aksara Jawa online" → https://alihaksarajawa.id/, rel="nofollow noreferrer noopener" (Nofollow). Sheet: Live.
- Bitbucket mirror nbkdevs/keyboard-aksara-jawa (baris 48): LIVE https://bitbucket.org/nbkdevs/keyboard-aksara-jawa (publik, is_private false; proyek "Softrank"; README khusus mirror, commit 5078eda). README "papan tombol Jawa" → /blog/keyboard-aksara-jawa/, rel="nofollow" (Nofollow). Website repo = /blog/keyboard-aksara-jawa/. Sheet: Live.
- Context7 repo font-aksara-jawa (baris 49): halaman library LIVE https://context7.com/nbkdevs/font-aksara-jawa (dikirim lewat masuk GitHub nbkdevs; terindeks, 21 cuplikan). Halaman hanya menautkan ke GitHub (rel="noopener noreferrer"); tidak ada tautan ke alihaksarajawa.id di halaman library. Sheet: Item URL diisi, Link Type "No site link", Status Live.
- Peerlist proyek 'Keyboard Aksara Jawa' (baris 50): LIVE https://peerlist.io/nbkdevs/project/keyboard-aksara-jawa (publik, tanpa review/bayar). Tombol "Visit" → https://alihaksarajawa.id/?ref=peerlist&utm_source=peerlist, rel="noopener noreferrer nofollow ugc" (Nofollow). Sheet: Live.

Cek ulang (siang):
- npmmirror (baris 26): kini tersinkron ke 1.0.0 (sebelumnya 0.0.0-stage). Halaman (dirender) menampilkan README "Aksara Jawa", "alihaksarajawa.id", "panduan Aksara Jawa" dan tautan homepage → beranda, tanpa rel (Dofollow). Sheet: Status Live.
- RubyDoc.info (baris 40): masih 404. Tetap Pending Review.
- Ruby Toolbox (baris 46): tetap LIVE.
- Amazon Appstore (baris 5–15): "No results … in Apps & Games" untuk "Keyboard Aksara Jawa" di .com, .de, .co.jp, .es, .it, .com.mx; .com.br dan .ca tidak memberi hasil yang bisa dibaca. Tetap Pending Review; perbaikan 1.0.1 masih menunggu kata sandi konsol Amazon dari Nazzal.

## 20 Des 2026 (Minggu, Hari 9) — dicatat 21 Des
Bagian build/CLI selesai 20 Des (lihat day9/notes.md); bagian peramban juga selesai 20 Des, tetapi belum dicatat di sini atau di sheet sampai 21 Des.
- ClawHub skill alih-aksara-jawa 1.0.0 (baris 51): LIVE https://clawhub.ai/nbkdevs/skills/alih-aksara-jawa . SKILL.md "Aksara Jawa" → https://alihaksarajawa.id/, tanpa rel (Dofollow). Sheet: Live.
- Context7 repo keyboard-aksara-jawa (baris 52): halaman library LIVE https://context7.com/nbkdevs/keyboard-aksara-jawa (terindeks). Halaman hanya menautkan ke GitHub; llms.txt yang dihasilkan Context7 tidak memuat tautan situs (llms.txt repo punya "Keyboard Aksara Jawa" → /blog/keyboard-aksara-jawa/). Sheet: Link Type "No site link", Status Live (sama seperti baris 49).
- VS Code Marketplace nbkdevs.aksara-jawa 1.0.0 (baris 53): LIVE https://marketplace.visualstudio.com/items?itemName=nbkdevs.aksara-jawa (rilis 20 Des 2026 11:31 PKT). README "font Jawa Unicode" → /blog/font-aksara-jawa/, rel="noreferrer noopener nofollow" (Nofollow). Sheet: Live.
- Indie Hackers (baris 54): belum ada hasil tercatat pada 20 Des.

## 21 Des 2026 (Senin, Hari 10)
Hari 10 = baris 55–57, ditambah sisa Hari 9 (baris 54).
- Indie Hackers produk 'Alih Aksara Jawa' (baris 54, sisa Hari 9): DILEWATI. Peramban sudah masuk sebagai nbkshing, tetapi https://www.indiehackers.com/products/new memberi 404; tombol "Add product" juga mengarah ke sana. Tidak ada halaman produk "Alih Aksara Jawa". Formulir produk di halaman edit profil hanya menambah entri profil, bukan halaman produk publik, jadi tidak dipakai. Sheet: Skipped.
- Launching Next (baris 55): DILEWATI sesuai aturan Nazzal 12 Des (jangan kirim ke situs antrean panjang; antrean gratis Launching Next ~4 bulan). Sheet: Skipped.
- PitchWall (baris 56): DILEWATI sesuai aturan yang sama (antrean review minimal 30 hari, dicatat di proyek bjs-menu). Sheet: Skipped.
- UI Comet (baris 57): DILEWATI. https://launches.uicomet.com/submit = 404; tidak ada halaman submit gratis, hanya penempatan sponsor berbayar (mulai $100). Tidak dibayar. Sheet: Skipped.
- Tidak ada item Hari 11+ yang dikerjakan.

Cek ulang:
- RubyDoc.info (baris 40): masih HTTP 202 (sedang diproses). Tetap Pending Review.
- Amazon Appstore (baris 5–15): .de, .it, .es, .com.au menampilkan "No results" untuk "Keyboard Aksara Jawa"; .co.jp tanpa hasil produk; .com, .ca, .com.br, .com.mx (503) dan .co.uk, .fr (202 kosong) tidak bisa dibaca. Aplikasi kita tidak ditemukan. Tetap Pending Review; unggahan 1.0.1 masih menunggu kata sandi konsol Amazon dari Nazzal.


## 22 Des 2026 (Selasa, Hari 11)
Hari 11 = baris 58–60. Tidak ada sisa hari sebelumnya yang bisa dikerjakan ulang (Indie Hackers, Launching Next, PitchWall, UI Comet sudah Skipped). Tidak ada item Hari 12+ yang dikerjakan.

- Product Hunt 'Alih Aksara Jawa' (baris 58): DIKIRIM lewat peramban box (akun NBK Devs @nbk_devs, sudah masuk). Dijadwalkan launch 22 Des 2026 12:01 AM PST (= 1:01 PM PKT hari ini). URL produk https://www.producthunt.com/products/alih-aksara-jawa (tanpa query). Tombol "Visit website" → https://alihaksarajawa.id/?ref=producthunt&utm_source=producthunt, rel="noreferrer noopener ugc" (Nofollow, sesuai rencana). Halaman publik belum bisa dicek dari luar saat terjadwal (curl 403 Cloudflare; dilihat dari akun pembuat). Teks bahasa Indonesia; deskripsi dipendekkan sedikit karena batas 260 karakter PH. Kit: day11/producthunt.md, grafis day11/producthunt/. Sheet: Item URL diisi, Link Type Nofollow, Status Pending Review (ubah ke Live setelah launch dan halaman publik terverifikasi).
- TinyLaunch (baris 59): DILEWATI sesuai aturan Nazzal 12 Des (jangan kirim ke situs dengan antrean/jadwal launch panjang; playbook menyebut TinyLaunch scheduled launches; proyek bjs-menu mencatat TinyLaunch Skipped dengan aturan yang sama; Massar dijadwalkan launch 11 Jan 2027). Sheet: Skipped.
- Snap Updates (baris 60): DILEWATI. snapupdates.com dan www.snapupdates.com dialihkan ke halaman HugeDomains "domain for sale" (domain parkir/dijual), sama seperti catatan proyek Massar. Sheet: Skipped.

Cek ulang:
- RubyDoc.info (baris 40): masih HTTP 404. Tetap Pending Review.
- Amazon Appstore (baris 5–15): .de, .it, .es, .co.jp, .com.au menampilkan "No results … in Apps & Games" untuk "Keyboard Aksara Jawa"; .com, .ca, .com.mx (503), .co.uk, .fr (202 kosong) dan .com.br (halaman kecil tanpa hasil) tidak bisa dibaca. Aplikasi kita tidak ditemukan. Tetap Pending Review; unggahan 1.0.1 masih menunggu kata sandi konsol Amazon dari Nazzal.


## 23 Des 2026 (Rabu, Hari 12)
Hari 12 = baris 61–63. Tidak ada sisa hari sebelumnya yang bisa dikerjakan ulang (Indie Hackers, Launching Next, PitchWall, UI Comet, TinyLaunch, Snap Updates sudah Skipped). Tidak ada item Hari 13 yang dikerjakan.

- Open VSX nbkdevs.aksara-jawa 1.0.0 (baris 61): DIUNGGAH. Masuk ke open-vsx.org lewat GitHub (nbkdevs), token akses baru dibuat di pengaturan (disimpan hanya di berkas lokal day12/.ovsx_pat, tidak dicetak), lalu `ovsx publish` .vsix yang sama dengan VS Code Marketplace (font-aksara-jawa/vscode/release/aksara-jawa-1.0.0-openvsx.vsix; 13 tes lulus) → "Published nbkdevs.aksara-jawa v1.0.0". Namespace nbkdevs sudah ada. Namun halaman publik https://open-vsx.org/extension/nbkdevs/aksara-jawa masih "Extension Not Found" (API 404). Di Settings → Extensions milik nbkdevs ekstensi terdaftar v1.0.0 dengan tanda "Namespace not verified", sama seperti BJ's Meal Totaler dan Ore Y-Level. Jadi belum publik sampai namespace nbkdevs diverifikasi oleh Open VSX/Eclipse. README berisi "font Jawa Unicode" → /blog/font-aksara-jawa/ (rel belum bisa dicek). Sheet: Item URL diisi, Status Pending Review.
- Codeberg mirror hanacaraka-latih (baris 62): TERTUNDA. Codeberg memblokir IP box: HTTP 429 "Your IP address has been blocked by Codeberg" untuk halaman web dan API (IPv4 dan IPv6), dari peramban maupun curl. Tidak ada yang dibuat. README khusus Codeberg sudah disiapkan: day12/codeberg/README.md (satu tautan situs: "urutan Hanacaraka" → /blog/hanacaraka/; tautan merek ke beranda dilepas agar hanya halaman Hanacaraka yang ditautkan). Website repo: https://alihaksarajawa.id/blog/hanacaraka/. Sheet: tetap Planned; coba lagi besok.
- SourceForge proyek aksara-jawa-nama (baris 63): TERTUNDA. Peramban box tidak masuk ke SourceForge, dan pengelola kata sandi tidak menawarkan login tersimpan untuk iamnazzal; tidak ada login SourceForge yang bisa dipakai di sini. Tidak membuat akun baru. Proyek belum ada (404). Kit siap: day12/sourceforge/PROJECT.md (deskripsi Indonesia, tautan "nama dalam Aksara Jawa" → /aksara-jawa-nama/, website /aksara-jawa-nama/, MIT) dan day12/sourceforge/aksara-jawa-nama-1.0.0.zip (sumber Rust+PHP, tes Rust lulus). Perlu Nazzal masuk ke SourceForge sebagai iamnazzal di peramban box. Sheet: tetap Planned.

Cek ulang:
- Product Hunt (baris 58): LIVE. Halaman produk https://www.producthunt.com/products/alih-aksara-jawa terbuka (launchState "live", diluncurkan 22 Des). Tombol "Visit website" dan tautan Company Info → https://alihaksarajawa.id/?ref=producthunt&utm_source=producthunt, rel="noreferrer noopener ugc" (Nofollow). Sheet: Status Live.
- RubyDoc.info (baris 40): masih HTTP 404. Tetap Pending Review.
- Amazon Appstore (baris 5–15): .com.au "No results … in Apps & Games"; .com menampilkan hasil keyboard lain tanpa "Keyboard Aksara Jawa"; .ca, .com.br, .com.mx, .de, .es, .it halaman galat; .co.uk, .fr kosong; .co.jp tidak terbaca. Aplikasi kita tidak ditemukan. Tetap Pending Review; unggahan 1.0.1 masih menunggu kata sandi konsol Amazon dari Nazzal.

## 24 Des 2026 (Kamis, Hari 13): sapuan akhir
Hari 13 = cek ulang semua baris, perbarui tautan "lainnya" di README GitHub, perbarui STATUS.md, laporan akhir. Tidak ada batch baru hari ini. Sisa Hari 12: Codeberg (baris 62) dan SourceForge (baris 63).

Sisa Hari 12:
- Codeberg mirror hanacaraka-latih (baris 62): TERTUNDA. Blokir IP Codeberg sudah hilang (profil nbkdevs 200; API repo 404 = repo belum ada). Tetapi peramban box tidak masuk ke Codeberg, dan "Sign in with GitHub" (GitHub nbkdevs) mengarah ke https://codeberg.org/user/link_account yang meminta kata sandi Codeberg nbkdevs + captcha. Tidak ada token Codeberg di box. Mirror lokal siap: day13/codeberg-mirror/ (README khusus Codeberg, satu tautan "urutan Hanacaraka" → /blog/hanacaraka/). Perlu Nazzal menautkan/masuk ke Codeberg sebagai nbkdevs di peramban box. Sheet: tetap Planned.
- SourceForge proyek aksara-jawa-nama (baris 63): TERTUNDA. Peramban box tidak masuk (hanya formulir nama pengguna + kata sandi, tanpa login Google/GitHub), tidak ada login tersimpan. Proyek belum ada (404). Kit siap di day12/sourceforge/. Perlu Nazzal masuk ke SourceForge sebagai iamnazzal di peramban box. Sheet: tetap Planned.

Cek ulang semua baris (HTML disimpan di _cek24/):
- Baris Live yang rel dan targetnya sama dengan sheet: 2 Edge (privacy policy → /kebijakan-privasi/ rel noopener noreferrer = Dofollow; nama pengembang "NBK Apps" → /blog/keyboard-aksara-jawa/ tanpa rel), 3 dan 16 AMO (tautan lewat pengalih keluar Mozilla, rel nofollow → beranda), 17, 20, 23, 31, 45 GitHub (nofollow), 19 PyPI (nofollow; meta googlebot noindex), 24 jsDelivr (nofollow), 25 UNPKG (tanpa rel, Dofollow), 26 npmmirror (tanpa rel, Dofollow), 27 Yarn (noopener noreferrer, Dofollow), 28 PyPI Stats (tanpa rel, Dofollow), 29 crates.io (kolom homepage tanpa rel = Dofollow; README nofollow), 30 Packagist (nofollow; halaman meta noindex, nofollow), 32 Socket (nofollow ugc), 33 deps.dev (nofollow), 35 Safety DB (noopener noreferrer, Dofollow), 36 docs.rs (tanpa rel, Dofollow), 37 RubyGems (nofollow), 38 NuGet (nofollow; halaman masih meta noindex), 39 dan 51 ClawHub (tanpa rel, Dofollow), 41 lib.rs (nofollow ugc), 42 pub.dev (ugc), 43 HF Space alih-aksara-jawa (tautan di aplikasi "Aksara Jawa" tanpa rel, Dofollow), 44 berkas HTML (tanpa rel, Dofollow), 47 GitLab (nofollow), 48 Bitbucket (nofollow), 49 dan 52 Context7 (hanya tautan ke GitHub, tanpa tautan situs; kini halaman Context7 font menampilkan teks llms.txt berisi "[Font Aksara Jawa](...)" tetapi sebagai teks, bukan tautan), 53 VS Code Marketplace (nofollow), 50 Peerlist (nofollow ugc; halaman meta noindex nofollow ugc).
- Baris 4 Chrome Web Store tema Batik: halaman publik terbuka, URL beranda ada di data halaman tetapi tidak ada tautan yang bisa diklik yang terlihat. Tetap Live.
- Baris 21 Docker Hub: README "papan tombol Jawa" → /blog/keyboard-aksara-jawa/, rel="noopener noreferrer" (Dofollow). Sheet masih Nofollow.
- Baris 22 HF Space keyboard: tautan di aplikasi Space "Keyboard Aksara Jawa" → /blog/keyboard-aksara-jawa/ tanpa rel (Dofollow); tampilan berkas README nofollow. Sheet Nofollow (berdasarkan README).
- Baris 46 Ruby Toolbox: tombol "Homepage" → /blog/hanacaraka/ tanpa rel (Dofollow); README "Hanacaraka" dan "Alih Aksara Jawa" nofollow. Sheet Nofollow (diubah 19 Des karena anchor rencana).
- Baris 18 npm, 34 Ecosyste.ms, 58 Product Hunt: halaman tantangan bot hari ini, rel tidak bisa dibaca ulang; tidak berubah dari verifikasi sebelumnya.
- Baris 40 RubyDoc.info: masih belum ada (404 / 521). Tetap Pending Review.
- Baris 61 Open VSX: masih "Extension Not Found" (API 404), namespace nbkdevs belum diverifikasi. Tetap Pending Review.
- Baris 5–15 Amazon: .com, .ca, .co.jp, .com.au "No results"; .com.br dan .com.mx hasil umum tanpa aplikasi kita; .co.uk, .de, .es, .fr, .it halaman galat. Aplikasi tidak ditemukan. Tetap Pending Review; unggahan 1.0.1 masih menunggu kata sandi konsol Amazon dari Nazzal.
- Baris 54–57, 59, 60: tetap Skipped.
- Indexabilitas: noindex ditemukan di NuGet (38), Packagist (30), Peerlist (50), PyPI (19, googlebot noindex), UNPKG (25, header). Catatan Nazzal 23 Des: kecualikan baris NuGet dari sheet pelacak sampai NuGet menghapus noindex; belum dihapus, menunggu keputusan Nazzal.

README GitHub (tautan ringan, sesuai arahan Nazzal 23 Des: jangan saling menautkan semua aset):
- alih-aksara-jawa: bagian "Coba tanpa memasang" → HF Space iamnazzal/alih-aksara-jawa dan npm.
- keyboard-aksara-jawa: baris Image Docker di tabel → tautan Docker Hub.
- aksara-jawa-nama: nama paket di tabel "Isi repositori" → crates.io dan Packagist.
- hanacaraka-latih: di "Pasang" → PyPI dan RubyGems.
- font-aksara-jawa: bagian "Ekstensi VS Code" → VS Code Marketplace.
- Tautan situs di README tidak diubah. Usulan: day13/readme-proposals.md.
