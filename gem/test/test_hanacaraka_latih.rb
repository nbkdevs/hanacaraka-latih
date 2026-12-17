# frozen_string_literal: true

require "minitest/autorun"
require "stringio"
require "tmpdir"
require_relative "../lib/hanacaraka_latih"
require_relative "../lib/hanacaraka_latih/cli"

class HanacarakaLatihTest < Minitest::Test
  H = HanacarakaLatih

  def test_dua_puluh_aksara_dan_urutan
    assert_equal 20, H::AKSARA.size
    assert_equal((1..20).to_a, H::AKSARA.map { |a| a[:nomor] })
    assert_equal %w[ha na ca ra ka], H::BARIS[0].map(&:last)
    assert_equal %w[ma ga ba tha nga], H::BARIS[3].map(&:last)
    assert_equal 20, H::AKSARA.map { |a| a[:aksara] }.uniq.size
  end

  def test_kode_unicode
    assert_equal "U+A9B2", H.cari("ha")[:kode]
    assert_equal "U+A99A", H.cari("nya")[:kode]
    H::AKSARA.each { |a| assert_includes 0xA980..0xA9DF, a[:aksara].ord }
  end

  def test_cari
    assert_equal "ꦚ", H.cari("nya")[:aksara]
    assert_equal "dha", H.cari("ꦝ")[:latin]
    assert_equal "nga", H.cari("20")[:latin]
    assert_equal "ha", H.cari("1")[:latin]
    assert_equal " DHA ", " DHA "
    assert_equal "dha", H.cari(" DHA ")[:latin]
    assert_nil H.cari("21")
    assert_nil H.cari("0")
    assert_nil H.cari("")
    assert_nil H.cari("xyz")
  end

  def test_arti_dan_sandhangan
    assert_equal 4, H::ARTI_BARIS.size
    assert_equal 9, H::SANDHANGAN.size
  end

  def test_buat_soal
    s = H::KuisSoal.buat_soal(30, seed: 3)
    assert_equal 30, s.size
    s.each { |q| assert_equal H.cari(q[:tanya])[:latin], q[:jawaban] }
    l = H::KuisSoal.buat_soal(5, arah: :latin, baris: 2, seed: 1)
    l.each { |q| assert_equal 2, H.cari(q[:tanya])[:baris] }
    assert_raises(ArgumentError) { H::KuisSoal.buat_soal(3, arah: :lain) }
    assert_raises(ArgumentError) { H::KuisSoal.buat_soal(3, baris: 7) }
    assert_equal H::KuisSoal.buat_soal(10, seed: 42), H::KuisSoal.buat_soal(10, seed: 42)
  end

  def test_kuis
    k = H::Kuis.new(4, seed: 5)
    k.soal.each { |s| k.jawab(" #{s[:jawaban].upcase} ") }
    assert_equal({ benar: 4, total: 4, persen: 100 }, k.skor)
    assert k.selesai?
    assert_raises(IndexError) { k.jawab("ha") }

    k2 = H::Kuis.new(3, seed: 5)
    k2.jawab("salah")
    assert_equal 1, k2.salah.size
    assert_equal 0, k2.skor[:benar]
  end

  def test_leitner_naik_dan_turun
    d = {}
    H::Leitner.catat(d, "ha", true, sekarang: 100)
    assert_equal 2, d["ha"]["kotak"]
    5.times { H::Leitner.catat(d, "ha", true, sekarang: 100) }
    assert_equal 5, d["ha"]["kotak"]
    H::Leitner.catat(d, "ha", false, sekarang: 200)
    assert_equal 1, d["ha"]["kotak"]
  end

  def test_jatuh_tempo_menunggu_jeda
    d = {}
    H::Leitner.catat(d, "ha", true, sekarang: 1000) # kotak 2 -> 1 hari
    ada = ->(t) { H::Leitner.jatuh_tempo(d, sekarang: t).any? { |a| a[:latin] == "ha" } }
    refute ada.call(1000 + 3600)
    assert ada.call(1000 + 86_400)
    assert_equal 20, H::Leitner.jatuh_tempo({}, sekarang: 0).size
  end

  def test_simpan_dan_muat
    Dir.mktmpdir do |t|
      p = File.join(t, "x.json")
      H::Leitner.simpan({ "na" => { "kotak" => 3, "terakhir" => 5 } }, p)
      assert_equal 3, H::Leitner.muat(p)["na"]["kotak"]
      assert_equal({}, H::Leitner.muat(File.join(t, "tidak-ada.json")))
      assert_equal({ 1 => 19, 2 => 0, 3 => 1, 4 => 0, 5 => 0 }, H::Leitner.ringkasan(H::Leitner.muat(p)))
    end
  end

  def jalan(*argv, masuk: "")
    out = StringIO.new
    err = StringIO.new
    kode = H::CLI.jalankan(argv, masuk: StringIO.new(masuk), keluar: out, galat: err)
    [kode, out.string, err.string]
  end

  def test_cli_baris
    kode, out, = jalan("baris")
    assert_equal 0, kode
    assert_includes out, "ꦲ ha  ꦤ na  ꦕ ca  ꦫ ra  ꦏ ka"
  end

  def test_cli_bantuan_dan_versi
    kode, out, = jalan
    assert_equal 0, kode
    assert_includes out, "PEMAKAIAN"
    _, out, = jalan("--versi")
    assert_equal "hanacaraka-latih 1.0.0\n", out
    kode, _, err = jalan("tidakada")
    assert_equal 2, kode
    assert_includes err, "tidak dikenal"
  end

  def test_cli_cari
    kode, out, = jalan("cari", "nya")
    assert_equal 0, kode
    assert_includes out, "ꦚ"
    kode, _, err = jalan("cari", "zzz")
    assert_equal 1, kode
    assert_includes err, "Tidak ditemukan"
  end

  def test_cli_kartu
    _, out, = jalan("kartu", "--baris", "2")
    assert_equal 5, out.strip.lines.size
    _, out, = jalan("kartu")
    assert_equal 20, out.strip.lines.size
  end

  def test_cli_arti_sandhangan
    _, out, = jalan("arti")
    assert_includes out, "ada utusan"
    _, out, = jalan("sandhangan")
    assert_includes out, "pangkon"
  end

  def test_cli_kuis_dengan_jawaban_benar
    kunci = H::KuisSoal.buat_soal(4, seed: 9).map { |s| s[:jawaban] }
    _, out, = jalan("kuis", "-n", "4", "--seed", "9", masuk: kunci.join("\n") + "\n")
    assert_includes out, "Skor: 4/4 (100%)"
  end

  def test_cli_kuis_latin
    soal = H::KuisSoal.buat_soal(3, arah: :latin, seed: 2)
    _, out, = jalan("kuis", "-n", "3", "--arah", "latin", "--seed", "2", masuk: soal.map { |s| s[:jawaban] }.join("\n") + "\n")
    assert_includes out, "Aksara untuk"
    assert_includes out, "Skor: 3/3 (100%)"
  end

  def test_cli_latih_dan_statistik
    Dir.mktmpdir do |t|
      p = File.join(t, "kemajuan.json")
      daftar = H::Leitner.jatuh_tempo({}, seed: 1).first(3)
      _, out, = jalan("latih", "-n", "3", "--seed", "1", "--berkas", p, masuk: daftar.map { |a| a[:latin] }.join("\n") + "\n")
      assert_includes out, "Skor sesi: 3/3"
      data = H::Leitner.muat(p)
      assert_equal 3, data.values.count { |v| v["kotak"] == 2 }
      _, out, = jalan("statistik", "--berkas", p)
      assert_includes out, "Kotak 2:  3"
    end
  end
end
