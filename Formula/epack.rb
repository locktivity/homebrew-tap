class Epack < Formula
  desc "CLI for creating and verifying evidence packs (full: components)"
  homepage "https://github.com/locktivity/epack"
  license "Apache-2.0"
  version "0.14.0"

  on_macos do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.0/epack-darwin-arm64"
      sha256 "aaaa97ea7f7ffe1b122b761c40951c47ad25a03e88478857928354d3362abc48"
      def install
        bin.install "epack-darwin-arm64" => "epack"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.0/epack-darwin-amd64"
      sha256 "a9442d0e7c8b53cefe27adbe78a80820fe48c88b4f015cb84786fb8df5d81a83"
      def install
        bin.install "epack-darwin-amd64" => "epack"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.0/epack-linux-arm64"
      sha256 "e9830f9c28499012132a2b69732d6ab67f721f617ccbd517f4c09ed02a98c347"
      def install
        bin.install "epack-linux-arm64" => "epack"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.0/epack-linux-amd64"
      sha256 "b149d7600c04ed200bf475b45b6441e9adfa399c3a9642868de597040053a0aa"
      def install
        bin.install "epack-linux-amd64" => "epack"
      end
    end
  end

  test do
    system "#{bin}/epack", "version"
  end
end
