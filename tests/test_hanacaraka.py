import io
import json
import os
import tempfile
import unittest
from contextlib import redirect_stdout

from hanacaraka_latih import AKSARA, BARIS, Kuis, buat_soal, cari, periksa
from hanacaraka_latih import cli, leitner


class TestData(unittest.TestCase):
    def test_dua_puluh_aksara_empat_baris(self):
        self.assertEqual(len(AKSARA), 20)
        self.assertEqual([len(b) for b in BARIS], [5, 5, 5, 5])

    def test_urutan_hanacaraka(self):
        self.assertEqual("".join(a["aksara"] for a in AKSARA), "ꦲꦤꦕꦫꦏꦢꦠꦱꦮꦭꦥꦝꦗꦪꦚꦩꦒꦧꦛꦔ")
        self.assertEqual(" ".join(a["latin"] for a in AKSARA), "ha na ca ra ka da ta sa wa la pa dha ja ya nya ma ga ba tha nga")

    def test_kode_unicode_dalam_blok_jawa(self):
        for a in AKSARA:
            self.assertTrue(0xA980 <= ord(a["aksara"]) <= 0xA9DF)

    def test_cari(self):
        self.assertEqual(cari("dha")["aksara"], "ꦝ")
        self.assertEqual(cari("ꦔ")["latin"], "nga")
        self.assertEqual(cari("20")["latin"], "nga")
        self.assertIsNone(cari("xyz"))


class TestKuis(unittest.TestCase):
    def test_seed_dapat_diulang(self):
        self.assertEqual(buat_soal(8, seed=3), buat_soal(8, seed=3))

    def test_semua_aksara_muncul_dalam_20_soal(self):
        self.assertEqual({s["jawaban"] for s in buat_soal(20, seed=1)}, {a["latin"] for a in AKSARA})

    def test_batas_baris(self):
        self.assertTrue(all(s["jawaban"] in "ma ga ba tha nga".split() for s in buat_soal(10, baris=4, seed=2)))

    def test_periksa_abaikan_huruf_besar_dan_spasi(self):
        self.assertTrue(periksa({"jawaban": "dha"}, "  DHA "))
        self.assertFalse(periksa({"jawaban": "dha"}, "da"))

    def test_sesi_skor(self):
        k = Kuis(3, seed=5)
        for _ in range(3):
            k.jawab(k.soal_sekarang()["jawaban"])
        self.assertEqual(k.skor(), {"benar": 3, "total": 3, "persen": 100})
        self.assertIsNone(k.soal_sekarang())

    def test_arah_latin(self):
        s = buat_soal(1, arah="latin", seed=1)[0]
        self.assertTrue(0xA980 <= ord(s["jawaban"]) <= 0xA9DF)


class TestLeitner(unittest.TestCase):
    def test_kotak_naik_dan_turun(self):
        d = {}
        leitner.catat(d, "ha", True, sekarang=100)
        self.assertEqual(d["ha"]["kotak"], 2)
        leitner.catat(d, "ha", False, sekarang=200)
        self.assertEqual(d["ha"]["kotak"], 1)

    def test_jatuh_tempo_menunggu_jeda(self):
        d = {}
        leitner.catat(d, "ha", True, sekarang=1000)  # kotak 2 -> 1 hari
        ada = lambda t: "ha" in [a["latin"] for a in leitner.jatuh_tempo(d, sekarang=t)]
        self.assertFalse(ada(1000 + 3600))
        self.assertTrue(ada(1000 + 86400))

    def test_simpan_dan_muat(self):
        with tempfile.TemporaryDirectory() as t:
            p = os.path.join(t, "x.json")
            leitner.simpan({"na": {"kotak": 3, "terakhir": 5}}, p)
            self.assertEqual(leitner.muat(p)["na"]["kotak"], 3)
            self.assertEqual(leitner.muat(os.path.join(t, "tidak-ada.json")), {})


class TestCLI(unittest.TestCase):
    def jalan(self, *argv):
        buf = io.StringIO()
        with redirect_stdout(buf):
            kode = cli.main(list(argv))
        return kode, buf.getvalue()

    def test_baris(self):
        kode, out = self.jalan("baris")
        self.assertEqual(kode, 0)
        self.assertIn("ꦲ ha  ꦤ na  ꦕ ca  ꦫ ra  ꦏ ka", out)

    def test_cari(self):
        kode, out = self.jalan("cari", "nya")
        self.assertEqual(kode, 0)
        self.assertIn("ꦚ", out)

    def test_kartu_baris(self):
        _, out = self.jalan("kartu", "--baris", "2")
        self.assertEqual(len(out.strip().splitlines()), 5)

    def test_arti(self):
        _, out = self.jalan("arti")
        self.assertIn("ada utusan", out)

    def test_kuis_dengan_jawaban_benar(self):
        kunci = [s["jawaban"] for s in buat_soal(4, seed=9)]
        it = iter(kunci)
        args = cli.bangun_parser().parse_args(["kuis", "-n", "4", "--seed", "9"])
        buf = io.StringIO()
        with redirect_stdout(buf):
            cli._cmd_kuis(args, masukan=lambda _p: next(it))
        self.assertIn("Skor: 4/4 (100%)", buf.getvalue())


if __name__ == "__main__":
    unittest.main()
