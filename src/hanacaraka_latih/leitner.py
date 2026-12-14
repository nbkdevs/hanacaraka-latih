"""Latihan berjenjang (kotak Leitner sederhana) yang menyimpan kemajuan di berkas JSON."""
import json
import os
import random
import time

from .data import AKSARA

HARI = 86400
JEDA = {1: 0, 2: 1 * HARI, 3: 3 * HARI, 4: 7 * HARI, 5: 14 * HARI}


def lokasi_default():
    return os.environ.get("HANACARAKA_LATIH_DATA") or os.path.join(os.path.expanduser("~"), ".hanacaraka-latih.json")


def muat(path=None):
    path = path or lokasi_default()
    try:
        with open(path, encoding="utf-8") as f:
            return json.load(f)
    except (OSError, ValueError):
        return {}


def simpan(data, path=None):
    path = path or lokasi_default()
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=1)


def jatuh_tempo(data, sekarang=None, seed=None):
    """Daftar aksara yang waktunya diulang (kotak baru selalu muncul)."""
    sekarang = time.time() if sekarang is None else sekarang
    hasil = []
    for a in AKSARA:
        st = data.get(a["latin"], {"kotak": 1, "terakhir": 0})
        if sekarang - st["terakhir"] >= JEDA[st["kotak"]]:
            hasil.append(a)
    random.Random(seed).shuffle(hasil)
    return hasil


def catat(data, latin, benar, sekarang=None):
    sekarang = time.time() if sekarang is None else sekarang
    st = data.get(latin, {"kotak": 1, "terakhir": 0})
    st["kotak"] = min(5, st["kotak"] + 1) if benar else 1
    st["terakhir"] = sekarang
    data[latin] = st
    return st


def ringkasan(data):
    kotak = {i: 0 for i in range(1, 6)}
    for a in AKSARA:
        kotak[data.get(a["latin"], {"kotak": 1})["kotak"]] += 1
    return kotak
