class EpackCore < Formula
  desc "CLI for creating and verifying evidence packs (core: no components)"
  homepage "https://github.com/locktivity/epack"
  license "Apache-2.0"
  version "0.14.2"

  on_macos do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.2/epack-core-darwin-arm64"
      sha256 "ef995b738c4c30302c56c5a42b430900c37125189209ad37679bbc8b8dea58e7"
      def install
        bin.install "epack-core-darwin-arm64" => "epack-core"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.2/epack-core-darwin-amd64"
      sha256 "edf4f59e619a746dedabc78b331d4bf77f825ddad9432b640611de08e0e53478"
      def install
        bin.install "epack-core-darwin-amd64" => "epack-core"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/locktivity/epack/releases/download/v0.14.2/epack-core-linux-arm64"
      sha256 "84ce568ec735c33b7a4869c52686985b0d3f600984ad865971bff28c8feaadd5"
      def install
        bin.install "epack-core-linux-arm64" => "epack-core"
      end
    end
    on_intel do
      url "https://github.com/locktivity/epack/releases/download/v0.14.2/epack-core-linux-amd64"
      sha256 "33770e460a817022fa22235c4fe227e53237dee164aa41c15ed0de94882d4a8b"
      def install
        bin.install "epack-core-linux-amd64" => "epack-core"
      end
    end
  end

  test do
    system "#{bin}/epack-core", "version"
  end
end
