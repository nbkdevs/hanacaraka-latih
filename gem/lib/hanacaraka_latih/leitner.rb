# frozen_string_literal: true

module HanacarakaLatih
  # Latihan berjenjang (kotak Leitner sederhana) yang menyimpan kemajuan di berkas JSON.
  module Leitner
    HARI = 86_400
    JEDA = { 1 => 0, 2 => 1 * HARI, 3 => 3 * HARI, 4 => 7 * HARI, 5 => 14 * HARI }.freeze

    module_function

    def lokasi_default
      env = ENV["HANACARAKA_LATIH_DATA"]
      return env if env && !env.empty?

      File.join(Dir.home, ".hanacaraka-latih.json")
    end

    def muat(path = nil)
      path ||= lokasi_default
      data = JSON.parse(File.read(path, encoding: "UTF-8"))
      data.is_a?(Hash) ? data : {}
    rescue SystemCallError, JSON::ParserError
      {}
    end

    def simpan(data, path = nil)
      path ||= lokasi_default
      File.write(path, JSON.pretty_generate(data), encoding: "UTF-8")
    end

    # Daftar aksara yang waktunya diulang (kotak baru selalu muncul).
    def jatuh_tempo(data, sekarang: Time.now.to_f, seed: nil)
      hasil = AKSARA.select do |a|
        st = data[a[:latin]] || { "kotak" => 1, "terakhir" => 0 }
        sekarang - st["terakhir"].to_f >= JEDA[st["kotak"].to_i]
      end
      seed.nil? ? hasil.shuffle : hasil.shuffle(random: Random.new(seed))
    end

    # Jawaban benar naik satu kotak (maksimal 5), jawaban salah kembali ke kotak 1.
    def catat(data, latin, benar, sekarang: Time.now.to_f)
      st = data[latin] || { "kotak" => 1, "terakhir" => 0 }
      st["kotak"] = benar ? [5, st["kotak"].to_i + 1].min : 1
      st["terakhir"] = sekarang
      data[latin] = st
      st
    end

    def ringkasan(data)
      kotak = (1..5).to_h { |i| [i, 0] }
      AKSARA.each do |a|
        st = data[a[:latin]] || { "kotak" => 1 }
        kotak[st["kotak"].to_i] += 1
      end
      kotak
    end
  end
end
