# frozen_string_literal: true

# Hanacaraka Latih: kartu hafalan dan kuis 20 aksara Hanacaraka (Aksara Jawa).
# Tanpa dependensi, jalan offline.

require "json"
require "time"
require_relative "hanacaraka_latih/version"

module HanacarakaLatih
  # Empat baris Hanacaraka: [aksara, bunyi Latin].
  BARIS = [
    [["ꦲ", "ha"], ["ꦤ", "na"], ["ꦕ", "ca"], ["ꦫ", "ra"], ["ꦏ", "ka"]],
    [["ꦢ", "da"], ["ꦠ", "ta"], ["ꦱ", "sa"], ["ꦮ", "wa"], ["ꦭ", "la"]],
    [["ꦥ", "pa"], ["ꦝ", "dha"], ["ꦗ", "ja"], ["ꦪ", "ya"], ["ꦚ", "nya"]],
    [["ꦩ", "ma"], ["ꦒ", "ga"], ["ꦧ", "ba"], ["ꦛ", "tha"], ["ꦔ", "nga"]]
  ].freeze

  # 20 aksara pokok beserta kode Unicode, baris, dan urutan dalam baris.
  AKSARA = BARIS.each_with_index.flat_map do |baris, i|
    baris.each_with_index.map do |(a, l), j|
      { aksara: a, latin: l, kode: format("U+%04X", a.ord), baris: i + 1, urutan: j + 1, nomor: i * 5 + j + 1 }.freeze
    end
  end.freeze

  # Arti empat baris menurut dua rumusan populer. Ini tafsiran bacaan, bukan terjemahan baku.
  ARTI_BARIS = [
    { baris: "ha na ca ra ka", detikjateng: "ada utusan", goodnews: "ada sebuah kisah" },
    { baris: "da ta sa wa la", detikjateng: "(mereka) saling tidak cocok", goodnews: "terjadi sebuah pertarungan" },
    { baris: "pa dha ja ya nya", detikjateng: "sama-sama unggul", goodnews: "mereka sama-sama sakti" },
    { baris: "ma ga ba tha nga", detikjateng: "sama-sama menjadi mayat", goodnews: "dan akhirnya semuanya mati" }
  ].map(&:freeze).freeze

  # Sandhangan utama (tanda vokal dan penutup suku kata).
  SANDHANGAN = [
    { nama: "wulu", tanda: "ꦶ", bunyi: "i", contoh: "ꦏꦶ ki" },
    { nama: "suku", tanda: "ꦸ", bunyi: "u", contoh: "ꦏꦸ ku" },
    { nama: "pepet", tanda: "ꦼ", bunyi: "e (pepet)", contoh: "ꦏꦼ ke" },
    { nama: "taling", tanda: "ꦺ", bunyi: "é", contoh: "ꦏꦺ ké" },
    { nama: "taling tarung", tanda: "ꦺꦴ", bunyi: "o", contoh: "ꦏꦺꦴ ko" },
    { nama: "cecak", tanda: "ꦁ", bunyi: "-ng", contoh: "ꦏꦁ kang" },
    { nama: "layar", tanda: "ꦂ", bunyi: "-r", contoh: "ꦏꦂ kar" },
    { nama: "wignyan", tanda: "ꦃ", bunyi: "-h", contoh: "ꦏꦃ kah" },
    { nama: "pangkon", tanda: "꧀", bunyi: "mematikan vokal", contoh: "ꦏ꧀ k" }
  ].map(&:freeze).freeze

  module_function

  # Kembalikan data satu aksara dari bunyi Latin (mis. "dha"), atau nil.
  def aksara_dari_latin(latin)
    l = latin.to_s.strip.downcase
    AKSARA.find { |a| a[:latin] == l }
  end

  # Cari aksara dari bunyi Latin, huruf aksara, atau nomor urut 1-20.
  def cari(kunci)
    k = kunci.to_s.strip
    return nil if k.empty?
    return (k.to_i.between?(1, AKSARA.size) ? AKSARA[k.to_i - 1] : nil) if k.match?(/\A\d+\z/)

    AKSARA.find { |a| a[:aksara] == k } || aksara_dari_latin(k)
  end
end

require_relative "hanacaraka_latih/kuis"
require_relative "hanacaraka_latih/leitner"
