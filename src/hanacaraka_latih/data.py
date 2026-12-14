"""Data 20 aksara pokok (aksara nglegena) dalam empat baris Hanacaraka."""

# (aksara, latin, kode Unicode)
BARIS = [
    [("ꦲ", "ha"), ("ꦤ", "na"), ("ꦕ", "ca"), ("ꦫ", "ra"), ("ꦏ", "ka")],
    [("ꦢ", "da"), ("ꦠ", "ta"), ("ꦱ", "sa"), ("ꦮ", "wa"), ("ꦭ", "la")],
    [("ꦥ", "pa"), ("ꦝ", "dha"), ("ꦗ", "ja"), ("ꦪ", "ya"), ("ꦚ", "nya")],
    [("ꦩ", "ma"), ("ꦒ", "ga"), ("ꦧ", "ba"), ("ꦛ", "tha"), ("ꦔ", "nga")],
]

AKSARA = [
    {"aksara": a, "latin": l, "kode": "U+%04X" % ord(a), "baris": i + 1, "urutan": j + 1}
    for i, baris in enumerate(BARIS)
    for j, (a, l) in enumerate(baris)
]

# Arti empat baris menurut dua rumusan populer. Ini tafsiran bacaan, bukan terjemahan baku.
ARTI_BARIS = [
    {"baris": "ha na ca ra ka", "detikjateng": "ada utusan", "goodnews": "ada sebuah kisah"},
    {"baris": "da ta sa wa la", "detikjateng": "(mereka) saling tidak cocok", "goodnews": "terjadi sebuah pertarungan"},
    {"baris": "pa dha ja ya nya", "detikjateng": "sama-sama unggul", "goodnews": "mereka sama-sama sakti"},
    {"baris": "ma ga ba tha nga", "detikjateng": "sama-sama menjadi mayat", "goodnews": "dan akhirnya semuanya mati"},
]

# Sandhangan utama (tanda vokal dan penutup suku kata).
SANDHANGAN = [
    {"nama": "wulu", "tanda": "ꦶ", "bunyi": "i", "contoh": "ꦏꦶ ki"},
    {"nama": "suku", "tanda": "ꦸ", "bunyi": "u", "contoh": "ꦏꦸ ku"},
    {"nama": "pepet", "tanda": "ꦼ", "bunyi": "e (pepet)", "contoh": "ꦏꦼ ke"},
    {"nama": "taling", "tanda": "ꦺ", "bunyi": "é", "contoh": "ꦏꦺ ké"},
    {"nama": "taling tarung", "tanda": "ꦺꦴ", "bunyi": "o", "contoh": "ꦏꦺꦴ ko"},
    {"nama": "cecak", "tanda": "ꦁ", "bunyi": "-ng", "contoh": "ꦏꦁ kang"},
    {"nama": "layar", "tanda": "ꦂ", "bunyi": "-r", "contoh": "ꦏꦂ kar"},
    {"nama": "wignyan", "tanda": "ꦃ", "bunyi": "-h", "contoh": "ꦏꦃ kah"},
    {"nama": "pangkon", "tanda": "꧀", "bunyi": "mematikan vokal", "contoh": "ꦏ꧀ k"},
]


def aksara_dari_latin(latin):
    """Kembalikan data satu aksara dari bunyi Latin (mis. 'dha'), atau None."""
    latin = latin.strip().lower()
    for item in AKSARA:
        if item["latin"] == latin:
            return item
    return None


def cari(kunci):
    """Cari aksara dari bunyi Latin, huruf aksara, atau nomor urut 1-20."""
    kunci = kunci.strip()
    if not kunci:
        return None
    if kunci.isdigit():
        n = int(kunci)
        return AKSARA[n - 1] if 1 <= n <= len(AKSARA) else None
    for item in AKSARA:
        if item["aksara"] == kunci:
            return item
    return aksara_dari_latin(kunci)
