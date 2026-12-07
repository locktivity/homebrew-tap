class EpackCore < Formula
  desc "CLI for creating and verifying evidence packs (core: no components)"
  homepage "https://github.com/locktivity/epack"
  license "Apache-2.0"
  version "0.14.0"

  on_macos do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.0/epack-core-darwin-arm64"
      sha256 "0ba2d0ac2c1389a9f82978ceb5f990fbf1484065e1cde82ae59843dfb865a10b"
      def install
        bin.install "epack-core-darwin-arm64" => "epack-core"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.0/epack-core-darwin-amd64"
      sha256 "e455a426278b3275d18eec0ae5416b42286879b7b92bfbe62088965635e31aed"
      def install
        bin.install "epack-core-darwin-amd64" => "epack-core"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.0/epack-core-linux-arm64"
      sha256 "2a029a217e3bdc70006ebe38ec1869c8bc336aed75ab61cdaf8a000ff4c6ca47"
      def install
        bin.install "epack-core-linux-arm64" => "epack-core"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.0/epack-core-linux-amd64"
      sha256 "4aaec4e517f72106a92a3d40ecba6071e74beb86aefe684827ccaff53195b089"
      def install
        bin.install "epack-core-linux-amd64" => "epack-core"
      end
    end
  end

  test do
    system "#{bin}/epack-core", "version"
  end
end
