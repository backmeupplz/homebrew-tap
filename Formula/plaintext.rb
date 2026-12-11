class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.8"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.8/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "b8ffbb85fb1e98d361a067aec345b8fdf38005f064cbf154b27d21b7f2397312"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.8/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "27ddd68eab383e5d6489b4995639e9c9286aa9cc1c4b27eacbada04cf9f8532d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.8/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c66bc0d3682fb87bc60a52701d652174f9f976c0bead0dd6da2f5d15c80d99b7"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.8/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "05f823d54e30e406a39f9429c4aba72026e4c4a70dabf3b25d882b6477446cd2"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
