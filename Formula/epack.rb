class Epack < Formula
  desc "CLI for creating and verifying evidence packs (full: components)"
  homepage "https://github.com/locktivity/epack"
  license "Apache-2.0"
  version "0.14.2"

  on_macos do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.2/epack-darwin-arm64"
      sha256 "e553d3ed28914855725f3413188974a957178daad392b2b1db18018f034c641f"
      def install
        bin.install "epack-darwin-arm64" => "epack"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.2/epack-darwin-amd64"
      sha256 "048a599501bf3a74ffa7ed4f6ec6d3ffdc237da90d443bb7f0dea096d1203a25"
      def install
        bin.install "epack-darwin-amd64" => "epack"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.2/epack-linux-arm64"
      sha256 "d74d7da8e50bd7a3d6ecba65f5a19b4a46b6f1ec35ec24b977fc69ceae3564ca"
      def install
        bin.install "epack-linux-arm64" => "epack"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.2/epack-linux-amd64"
      sha256 "458ba5618a105fe31773ff573353cf5d1324328754fb1173d1b05d61896371b1"
      def install
        bin.install "epack-linux-amd64" => "epack"
      end
    end
  end

  test do
    system "#{bin}/epack", "version"
  end
end
