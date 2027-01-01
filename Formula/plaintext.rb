class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.35"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.35/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "12594ae7c4a65296a8b6e9f7aa536ed4f90f7003a24a7c76e3b582564d62335d"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.35/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "fd8794435fa30ce77223716034beae876198518ac6ef53ffc57b3ef8d4677cf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.35/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ed9dcfc8e4b0000e9ac421d8b11b7775d5c66bddbc00e54d39c4ffe7bbf80c9b"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.35/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a19acee60d653437a759d49a6eab0483f35b230af4879a7fd0c2e231e16c7e7"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
