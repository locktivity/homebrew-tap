class EpackCore < Formula
  desc "CLI for creating and verifying evidence packs (core: no components)"
  homepage "https://github.com/locktivity/epack"
  license "Apache-2.0"
  version "0.14.1"

  on_macos do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.1/epack-core-darwin-arm64"
      sha256 "22295f598270c7ed03cf8cd7523475782854355fff36ef2c4e50f7403bc8be09"
      def install
        bin.install "epack-core-darwin-arm64" => "epack-core"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.1/epack-core-darwin-amd64"
      sha256 "48b3c5a809d0d40401f884edd0232625ff756e049328d306dc15296346d0b980"
      def install
        bin.install "epack-core-darwin-amd64" => "epack-core"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.1/epack-core-linux-arm64"
      sha256 "36f2cd5b2ce927670dfd35df7ef15bf14c53410f21af01a7fac6af658e787e2a"
      def install
        bin.install "epack-core-linux-arm64" => "epack-core"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.1/epack-core-linux-amd64"
      sha256 "7295684214601c18cc318a2a225b6ce669d8458fea62be20b24a736ce27a4d08"
      def install
        bin.install "epack-core-linux-amd64" => "epack-core"
      end
    end
  end

  test do
    system "#{bin}/epack-core", "version"
  end
end
