class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.31"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.31/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "c42594c739a54685a7c40f9ac2260b7046477d60e6aa8c9e8c8b95fcac3ecdd3"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.31/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "9cff1e314f5375bb6c3538333b7d0cb7af633a4b1684ee672a8b076ac3849213"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.31/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c96af6ebe6770bdb50eea8eb9f681681cbb8c19e3ad47b1395b6d42bb54fd077"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.31/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d7728bb496803017c9e1370210e7919e0dd3921a4aa0f1ab13d68841963a0b25"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
