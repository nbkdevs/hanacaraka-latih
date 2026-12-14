"""Antarmuka baris perintah: hanacaraka-latih."""
import argparse
import sys

from . import __version__
from .data import AKSARA, ARTI_BARIS, BARIS, SANDHANGAN, cari
from .kuis import Kuis
from . import leitner


def _cetak_baris():
    for i, baris in enumerate(BARIS, 1):
        print("Baris %d: " % i + "  ".join("%s %s" % (a, l) for a, l in baris))


def _cmd_baris(args):
    _cetak_baris()
    print("\n20 aksara pokok (aksara nglegena), tiap aksara dibaca dengan vokal bawaan a.")
    return 0


def _cmd_arti(args):
    print("Arti empat baris (tafsiran bacaan dari legenda Aji Saka; rumusan berbeda tiap sumber):\n")
    for i, r in enumerate(ARTI_BARIS, 1):
        print("%d. %-18s  %s  |  %s" % (i, r["baris"], r["detikjateng"], r["goodnews"]))
    print("\nKolom 1: rumusan menurut DetikJateng. Kolom 2: rumusan menurut Good News from Indonesia.")
    return 0


def _cmd_kartu(args):
    sumber = [a for a in AKSARA if args.baris in (None, a["baris"])]
    for a in sumber:
        print("%2d. %s   %-4s  %s  (baris %d)" % (a["urutan"] + 5 * (a["baris"] - 1), a["aksara"], a["latin"], a["kode"], a["baris"]))
    return 0


def _cmd_sandhangan(args):
    for s in SANDHANGAN:
        print("%-14s %s   %-16s %s" % (s["nama"], s["tanda"], s["bunyi"], s["contoh"]))
    return 0


def _cmd_cari(args):
    item = cari(args.kunci)
    if not item:
        print("Tidak ditemukan: %s" % args.kunci, file=sys.stderr)
        return 1
    print("%s  %s  %s  (baris %d, urutan %d)" % (item["aksara"], item["latin"], item["kode"], item["baris"], item["urutan"]))
    return 0


def _cmd_kuis(args, masukan=input):
    kuis = Kuis(args.jumlah, args.arah, args.baris, args.seed)
    prompt = "Bunyi Latin dari %s ? " if args.arah == "aksara" else "Aksara untuk '%s' ? "
    while kuis.soal_sekarang() is not None:
        s = kuis.soal_sekarang()
        try:
            jawab = masukan(prompt % s["tanya"])
        except EOFError:
            break
        ok = kuis.jawab(jawab)
        print("Benar" if ok else "Salah, jawaban: %s" % s["jawaban"])
    r = kuis.skor() if kuis.posisi else {"benar": 0, "total": len(kuis.soal), "persen": 0}
    print("Skor: %d/%d (%d%%)" % (r["benar"], r["total"], r["persen"]))
    return 0


def _cmd_latih(args, masukan=input):
    data = leitner.muat(args.berkas)
    daftar = leitner.jatuh_tempo(data, seed=args.seed)[: args.jumlah]
    if not daftar:
        print("Belum ada yang perlu diulang. Kembali lagi besok.")
        return 0
    benar = 0
    for a in daftar:
        try:
            jawab = masukan("Bunyi Latin dari %s ? " % a["aksara"])
        except EOFError:
            break
        ok = jawab.strip().lower() == a["latin"]
        leitner.catat(data, a["latin"], ok)
        benar += ok
        print("Benar" if ok else "Salah, jawaban: %s" % a["latin"])
    leitner.simpan(data, args.berkas)
    k = leitner.ringkasan(data)
    print("Skor sesi: %d/%d. Kotak 1-5: %s" % (benar, len(daftar), " ".join(str(k[i]) for i in range(1, 6))))
    return 0


def bangun_parser():
    p = argparse.ArgumentParser(prog="hanacaraka-latih", description="Kartu hafalan dan kuis 20 aksara Hanacaraka (Aksara Jawa).")
    p.add_argument("--versi", action="version", version="hanacaraka-latih " + __version__)
    sp = p.add_subparsers(dest="perintah")
    sp.add_parser("baris", help="tampilkan empat baris Hanacaraka").set_defaults(fn=_cmd_baris)
    sp.add_parser("arti", help="arti empat baris menurut dua rumusan populer").set_defaults(fn=_cmd_arti)
    k = sp.add_parser("kartu", help="daftar kartu hafalan 20 aksara")
    k.add_argument("--baris", type=int, choices=[1, 2, 3, 4])
    k.set_defaults(fn=_cmd_kartu)
    sp.add_parser("sandhangan", help="tanda vokal dan penutup utama").set_defaults(fn=_cmd_sandhangan)
    c = sp.add_parser("cari", help="cari aksara dari bunyi, huruf, atau nomor urut")
    c.add_argument("kunci")
    c.set_defaults(fn=_cmd_cari)
    q = sp.add_parser("kuis", help="kuis interaktif")
    q.add_argument("-n", "--jumlah", type=int, default=10)
    q.add_argument("--arah", choices=["aksara", "latin"], default="aksara")
    q.add_argument("--baris", type=int, choices=[1, 2, 3, 4])
    q.add_argument("--seed", type=int)
    q.set_defaults(fn=_cmd_kuis)
    l = sp.add_parser("latih", help="latihan berjenjang yang mengingat kemajuan Anda")
    l.add_argument("-n", "--jumlah", type=int, default=10)
    l.add_argument("--seed", type=int)
    l.add_argument("--berkas", help="lokasi berkas kemajuan (bawaan: ~/.hanacaraka-latih.json)")
    l.set_defaults(fn=_cmd_latih)
    return p


def main(argv=None):
    p = bangun_parser()
    args = p.parse_args(argv)
    if not getattr(args, "fn", None):
        p.print_help()
        return 0
    return args.fn(args)


if __name__ == "__main__":
    sys.exit(main())
