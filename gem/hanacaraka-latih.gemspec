# frozen_string_literal: true

require_relative "lib/hanacaraka_latih/version"

Gem::Specification.new do |spec|
  spec.name = "hanacaraka-latih"
  spec.version = HanacarakaLatih::VERSION
  spec.authors = ["Alih Aksara Jawa"]
  spec.email = ["nbkdevs@gmail.com"]
  spec.summary = "Kartu hafalan dan kuis 20 aksara Hanacaraka (Aksara Jawa) untuk Ruby dan baris perintah."
  spec.description = "Gem untuk menghafal 20 aksara Hanacaraka (aksara nglegena Aksara Jawa): daftar empat baris, " \
                     "arti tiap baris, kartu hafalan, pencarian aksara, tanda sandhangan, kuis dua arah, dan latihan " \
                     "berjenjang (kotak Leitner) yang menyimpan kemajuan di berkas JSON. Pustaka dan CLI, tanpa dependensi, jalan offline."
  spec.homepage = "https://alihaksarajawa.id/blog/hanacaraka/"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"
  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "source_code_uri" => "https://github.com/nbkdevs/hanacaraka-latih/tree/master/gem",
    "bug_tracker_uri" => "https://github.com/nbkdevs/hanacaraka-latih/issues",
    "rubygems_mfa_required" => "true"
  }
  spec.files = Dir["lib/**/*.rb", "exe/*", "README.md", "LICENSE"]
  spec.bindir = "exe"
  spec.executables = ["hanacaraka-latih"]
  spec.require_paths = ["lib"]
end
