class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.21"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.21/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "8c8f06ead85bc805860734ca77db87753316713a0bb34f05f5835efb39338716"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.21/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "3dea1663708bcb495bd4139a10d38ccddc385db4721cd3ff9122ece82755a31a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.21/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bea3d8953deb09bb03069e714976912597d233266a63b903aa8c62a775922bf1"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.21/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "26c01893bf55234ccbf426922bd266714338b18bf756aa4f48daf583ec38b1d9"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
