# frozen_string_literal: true

require "optparse"
require_relative "../hanacaraka_latih"

module HanacarakaLatih
  # Antarmuka baris perintah: hanacaraka-latih.
  module CLI
    BANTUAN = <<~TXT
      hanacaraka-latih — kartu hafalan dan kuis 20 aksara Hanacaraka (Aksara Jawa)

      PEMAKAIAN:
          hanacaraka-latih PERINTAH [OPSI]

      PERINTAH:
          baris                 tampilkan empat baris Hanacaraka
          arti                  arti empat baris menurut dua rumusan populer
          kartu [--baris N]     daftar kartu hafalan 20 aksara
          sandhangan            tanda vokal dan penutup utama
          cari KUNCI            cari aksara dari bunyi, huruf, atau nomor urut (1-20)
          kuis [OPSI]           kuis interaktif
          latih [OPSI]          latihan berjenjang yang mengingat kemajuan Anda
          statistik [--berkas F]  kemajuan latihan per kotak Leitner

      OPSI KUIS/LATIH:
          -n, --jumlah N        jumlah soal (bawaan 10)
              --arah ARAH       kuis: aksara (lihat aksara, jawab Latin) atau latin (kebalikannya)
              --baris N         batasi ke baris 1-4
              --seed N          benih acak agar soal dapat diulang
              --berkas F        lokasi berkas kemajuan (bawaan: ~/.hanacaraka-latih.json)
          -h, --bantuan         tampilkan bantuan ini
          -V, --versi           tampilkan versi

      Dibuat oleh Alih Aksara Jawa (MIT).
    TXT

    module_function

    def cetak_baris(out)
      BARIS.each_with_index do |baris, i|
        out.puts "Baris #{i + 1}: " + baris.map { |a, l| "#{a} #{l}" }.join("  ")
      end
    end

    def jalankan(argv, masuk: $stdin, keluar: $stdout, galat: $stderr)
      argv = argv.dup
      perintah = argv.shift
      case perintah
      when nil, "-h", "--bantuan", "--help", "bantuan"
        keluar.puts BANTUAN
        0
      when "-V", "--versi", "--version"
        keluar.puts "hanacaraka-latih #{VERSION}"
        0
      when "baris"
        cetak_baris(keluar)
        keluar.puts "\n20 aksara pokok (aksara nglegena), tiap aksara dibaca dengan vokal bawaan a."
        0
      when "arti"
        keluar.puts "Arti empat baris (tafsiran bacaan dari legenda Aji Saka; rumusan berbeda tiap sumber):\n\n"
        ARTI_BARIS.each_with_index do |r, i|
          keluar.puts format("%d. %-18s  %s  |  %s", i + 1, r[:baris], r[:detikjateng], r[:goodnews])
        end
        keluar.puts "\nKolom 1: rumusan menurut DetikJateng. Kolom 2: rumusan menurut Good News from Indonesia."
        0
      when "kartu"
        o = { baris: nil }
        parse(argv, o) { |p| p.on("--baris N", Integer) { |v| o[:baris] = v } }
        return baris_salah(galat) unless o[:baris].nil? || (1..4).cover?(o[:baris])

        AKSARA.select { |a| o[:baris].nil? || a[:baris] == o[:baris] }.each do |a|
          keluar.puts format("%2d. %s   %-4s  %s  (baris %d)", a[:nomor], a[:aksara], a[:latin], a[:kode], a[:baris])
        end
        0
      when "sandhangan"
        SANDHANGAN.each { |s| keluar.puts format("%-14s %s   %-16s %s", s[:nama], s[:tanda], s[:bunyi], s[:contoh]) }
        0
      when "cari"
        if argv.empty?
          galat.puts "Beri kunci pencarian, mis.: hanacaraka-latih cari dha"
          return 2
        end
        item = HanacarakaLatih.cari(argv[0])
        unless item
          galat.puts "Tidak ditemukan: #{argv[0]}"
          return 1
        end
        keluar.puts "#{item[:aksara]}  #{item[:latin]}  #{item[:kode]}  (baris #{item[:baris]}, urutan #{item[:urutan]})"
        0
      when "kuis"
        o = { jumlah: 10, arah: :aksara, baris: nil, seed: nil }
        parse(argv, o) do |p|
          p.on("-n", "--jumlah N", Integer) { |v| o[:jumlah] = v }
          p.on("--arah A") { |v| o[:arah] = v.to_sym }
          p.on("--baris N", Integer) { |v| o[:baris] = v }
          p.on("--seed N", Integer) { |v| o[:seed] = v }
        end
        return baris_salah(galat) unless o[:baris].nil? || (1..4).cover?(o[:baris])
        unless %i[aksara latin].include?(o[:arah])
          galat.puts "arah harus 'aksara' atau 'latin'"
          return 2
        end
        o[:jumlah] = 1 if o[:jumlah] < 1
        kuis = Kuis.new(o[:jumlah], arah: o[:arah], baris: o[:baris], seed: o[:seed])
        prompt = o[:arah] == :aksara ? "Bunyi Latin dari %s ? " : "Aksara untuk '%s' ? "
        until kuis.selesai?
          s = kuis.soal_sekarang
          keluar.print format(prompt, s[:tanya])
          keluar.flush if keluar.respond_to?(:flush)
          jawab = masuk.gets
          break if jawab.nil?

          ok = kuis.jawab(jawab)
          keluar.puts ok ? "Benar" : "Salah, jawaban: #{s[:jawaban]}"
        end
        r = kuis.posisi.positive? ? kuis.skor : { benar: 0, total: kuis.soal.size, persen: 0 }
        keluar.puts "Skor: #{r[:benar]}/#{r[:total]} (#{r[:persen]}%)"
        0
      when "latih"
        o = { jumlah: 10, seed: nil, berkas: nil }
        parse(argv, o) do |p|
          p.on("-n", "--jumlah N", Integer) { |v| o[:jumlah] = v }
          p.on("--seed N", Integer) { |v| o[:seed] = v }
          p.on("--berkas F") { |v| o[:berkas] = v }
        end
        data = Leitner.muat(o[:berkas])
        daftar = Leitner.jatuh_tempo(data, seed: o[:seed]).first([o[:jumlah], 0].max)
        if daftar.empty?
          keluar.puts "Belum ada yang perlu diulang. Kembali lagi besok."
          return 0
        end
        benar = 0
        dijawab = 0
        daftar.each do |a|
          keluar.print "Bunyi Latin dari #{a[:aksara]} ? "
          keluar.flush if keluar.respond_to?(:flush)
          jawab = masuk.gets
          break if jawab.nil?

          ok = jawab.strip.downcase == a[:latin]
          Leitner.catat(data, a[:latin], ok)
          benar += 1 if ok
          dijawab += 1
          keluar.puts ok ? "Benar" : "Salah, jawaban: #{a[:latin]}"
        end
        Leitner.simpan(data, o[:berkas])
        k = Leitner.ringkasan(data)
        keluar.puts "Skor sesi: #{benar}/#{dijawab}. Kotak 1-5: #{(1..5).map { |i| k[i] }.join(' ')}"
        0
      when "statistik"
        o = { berkas: nil }
        parse(argv, o) { |p| p.on("--berkas F") { |v| o[:berkas] = v } }
        data = Leitner.muat(o[:berkas])
        k = Leitner.ringkasan(data)
        keluar.puts "Kemajuan latihan (jumlah aksara per kotak):"
        (1..5).each do |i|
          jeda = Leitner::JEDA[i] / Leitner::HARI
          keluar.puts format("  Kotak %d: %2d  %s", i, k[i], "█" * k[i]) + (i == 1 ? "  (baru / salah)" : "  (ulang setelah #{jeda} hari)")
        end
        hafal = AKSARA.select { |a| (data.dig(a[:latin], "kotak") || 1).to_i >= 4 }.map { |a| a[:aksara] }
        keluar.puts "Sudah cukup hafal (kotak 4-5): #{hafal.empty? ? '-' : hafal.join(' ')}"
        0
      else
        galat.puts "Perintah tidak dikenal: #{perintah}\nCoba: hanacaraka-latih --bantuan"
        2
      end
    rescue OptionParser::ParseError => e
      galat.puts "#{e.message}\nCoba: hanacaraka-latih --bantuan"
      2
    end

    def parse(argv, _o)
      p = OptionParser.new
      yield p
      p.parse!(argv)
    end

    def baris_salah(galat)
      galat.puts "baris harus 1-4"
      2
    end
  end
end
