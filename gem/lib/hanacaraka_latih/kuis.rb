# frozen_string_literal: true

module HanacarakaLatih
  module KuisSoal
    module_function

    # Buat daftar soal.
    # arah: :aksara (lihat aksara, jawab bunyi Latin) atau :latin (lihat Latin, tulis aksaranya).
    # baris: batasi ke baris tertentu (1-4), atau nil untuk semua.
    def buat_soal(jumlah = 10, arah: :aksara, baris: nil, seed: nil)
      arah = arah.to_sym
      raise ArgumentError, "arah harus 'aksara' atau 'latin'" unless %i[aksara latin].include?(arah)

      pool = AKSARA.select { |a| baris.nil? || a[:baris] == baris }
      raise ArgumentError, "baris harus 1-4" if pool.empty?

      rng = seed.nil? ? Random.new : Random.new(seed)
      urutan = pool.shuffle(random: rng)
      soal = []
      while soal.size < jumlah
        if urutan.empty?
          urutan = pool.shuffle(random: rng)
        end
        item = urutan.pop
        soal << if arah == :aksara
                  { tanya: item[:aksara], jawaban: item[:latin], arah: arah }
                else
                  { tanya: item[:latin], jawaban: item[:aksara], arah: arah }
                end
      end
      soal
    end

    # Benar bila jawaban sama dengan kunci (abaikan spasi dan huruf besar).
    def periksa(soal, jawaban)
      jawaban.to_s.strip.downcase == soal[:jawaban].downcase
    end
  end

  # Sesi kuis: panggil jawab untuk tiap soal, lalu skor.
  class Kuis
    attr_reader :soal, :benar, :salah, :posisi

    def initialize(jumlah = 10, arah: :aksara, baris: nil, seed: nil)
      @soal = KuisSoal.buat_soal(jumlah, arah: arah, baris: baris, seed: seed)
      @benar = 0
      @salah = []
      @posisi = 0
    end

    def soal_sekarang
      @posisi < @soal.size ? @soal[@posisi] : nil
    end

    def selesai?
      soal_sekarang.nil?
    end

    def jawab(teks)
      s = soal_sekarang
      raise IndexError, "kuis sudah selesai" if s.nil?

      ok = KuisSoal.periksa(s, teks)
      if ok
        @benar += 1
      else
        @salah << s
      end
      @posisi += 1
      ok
    end

    def skor
      { benar: @benar, total: @soal.size, persen: (100.0 * @benar / @soal.size).round }
    end
  end
end
