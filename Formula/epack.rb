class Epack < Formula
  desc "CLI for creating and verifying evidence packs (full: components)"
  homepage "https://github.com/locktivity/epack"
  license "Apache-2.0"
  version "0.14.1"

  on_macos do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.1/epack-darwin-arm64"
      sha256 "65a7bd466d15ae8368eb5f28c6b1fe8f573c10ccbf6892b2fab7355c631b8193"
      def install
        bin.install "epack-darwin-arm64" => "epack"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.1/epack-darwin-amd64"
      sha256 "366b4be76f65f34551d4dab38b7edefe9646adc67bba2ce46878ddcb692d2c8e"
      def install
        bin.install "epack-darwin-amd64" => "epack"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.1/epack-linux-arm64"
      sha256 "1f19b38ceed7bf99b2901f6d77ce1d7bdb21ad6bbeeb87e27bff0e0a6a0b4ffd"
      def install
        bin.install "epack-linux-arm64" => "epack"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.1/epack-linux-amd64"
      sha256 "fa4e7f8eb59e9428b76b559cfeae4877287ffeff6080636beaf41382fd7f1785"
      def install
        bin.install "epack-linux-amd64" => "epack"
      end
    end
  end

  test do
    system "#{bin}/epack", "version"
  end
end
