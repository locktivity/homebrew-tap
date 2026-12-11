class Epack < Formula
  desc "CLI for creating and verifying evidence packs (full: components)"
  homepage "https://github.com/locktivity/epack"
  license "Apache-2.0"
  version "0.14.3"

  on_macos do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.3/epack-darwin-arm64"
      sha256 "6b1e9e21ad1d969f14c7563cf261c8f8ebcff2e8371763144bdd0e78c86024b5"
      def install
        bin.install "epack-darwin-arm64" => "epack"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.3/epack-darwin-amd64"
      sha256 "43323e21c74090eec6945a7b7514aedb75f49b961aaa72b2f3d80d139b3144c8"
      def install
        bin.install "epack-darwin-amd64" => "epack"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.3/epack-linux-arm64"
      sha256 "480852d723b9a079e3bf292aa510f3f10f80dbd1d4e4036d268760cce6ff0827"
      def install
        bin.install "epack-linux-arm64" => "epack"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.3/epack-linux-amd64"
      sha256 "451dc8cc3684ca7023f3c936333a8e5c6c1b908f0a972cd79c50a44e38171d90"
      def install
        bin.install "epack-linux-amd64" => "epack"
      end
    end
  end

  test do
    system "#{bin}/epack", "version"
  end
end
