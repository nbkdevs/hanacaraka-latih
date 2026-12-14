"""Soal kuis dan pengacak dengan benih agar dapat diulang."""
import random


from .data import AKSARA


def buat_soal(jumlah=10, arah="aksara", baris=None, seed=None):
    """Buat daftar soal.

    arah: 'aksara' (lihat aksara, jawab bunyi Latin) atau 'latin' (lihat Latin, pilih aksara).
    baris: batasi ke baris tertentu (1-4), atau None untuk semua.
    """
    if arah not in ("aksara", "latin"):
        raise ValueError("arah harus 'aksara' atau 'latin'")
    pool = [a for a in AKSARA if baris is None or a["baris"] == baris]
    if not pool:
        raise ValueError("baris harus 1-4")
    rng = random.Random(seed)
    urutan = pool[:]
    rng.shuffle(urutan)
    soal = []
    while len(soal) < jumlah:
        if not urutan:
            urutan = pool[:]
            rng.shuffle(urutan)
        item = urutan.pop()
        if arah == "aksara":
            soal.append({"tanya": item["aksara"], "jawaban": item["latin"], "arah": arah})
        else:
            soal.append({"tanya": item["latin"], "jawaban": item["aksara"], "arah": arah})
    return soal


def periksa(soal, jawaban):
    """Benar bila jawaban sama dengan kunci (abaikan spasi dan huruf besar)."""
    return jawaban.strip().lower() == soal["jawaban"].lower()


class Kuis:
    """Sesi kuis: panggil jawab() untuk tiap soal, lalu skor()."""

    def __init__(self, jumlah=10, arah="aksara", baris=None, seed=None):
        self.soal = buat_soal(jumlah, arah, baris, seed)
        self.benar = 0
        self.salah = []
        self.posisi = 0

    def soal_sekarang(self):
        return self.soal[self.posisi] if self.posisi < len(self.soal) else None

    def jawab(self, teks):
        s = self.soal_sekarang()
        if s is None:
            raise IndexError("kuis sudah selesai")
        ok = periksa(s, teks)
        if ok:
            self.benar += 1
        else:
            self.salah.append(s)
        self.posisi += 1
        return ok

    def skor(self):
        return {"benar": self.benar, "total": len(self.soal), "persen": round(100 * self.benar / len(self.soal))}
