class EpackCore < Formula
  desc "CLI for creating and verifying evidence packs (core: no components)"
  homepage "https://github.com/locktivity/epack"
  license "Apache-2.0"
  version "0.14.3"

  on_macos do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.3/epack-core-darwin-arm64"
      sha256 "f39013a250060580531bf6dc3b485802f8d468d1fbf70389b3e61f7431292d44"
      def install
        bin.install "epack-core-darwin-arm64" => "epack-core"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.3/epack-core-darwin-amd64"
      sha256 "685fb9be044d05dadc5de5dda55648b157b209bdd5fa66f9f21bfbf4a71ba589"
      def install
        bin.install "epack-core-darwin-amd64" => "epack-core"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.3/epack-core-linux-arm64"
      sha256 "56c3e1ed350d963067396c8b915118dfa247adb7d00aca53551bcb659f9441c7"
      def install
        bin.install "epack-core-linux-arm64" => "epack-core"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.3/epack-core-linux-amd64"
      sha256 "a8dca065adaa3576fb912ca27badba323af8632eeaf2edbf76c36ba44e2c6d9e"
      def install
        bin.install "epack-core-linux-amd64" => "epack-core"
      end
    end
  end

  test do
    system "#{bin}/epack-core", "version"
  end
end
