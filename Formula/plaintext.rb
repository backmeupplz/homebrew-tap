class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.16"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.16/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "00ee99e0ea8d107a0472b9152022085c2db68fd5432b07e2d66335e384883398"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.16/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "b5738eeaed1ddeba1fb059644b8d523100db3980c0806eabfa46bba9c1fa2155"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.16/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "131da5f45f0e2c5c178315416066c8c2629557e06c3ee775dba129977a7b0696"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.16/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b76e726d0c31b216dc80413f0123f52860e375b9bbd2e1375e8f81911ea1433c"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
