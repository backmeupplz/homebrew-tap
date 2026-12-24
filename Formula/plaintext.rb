class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.17"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.17/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "50cb85fc3cdca4e1b569e392694827107a72ae67c9c724cd50255e90ace90553"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.17/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "c1cb11fecc7cf962b379dcbf9c57c403756c054e71df1d3285f88035f228ade9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.17/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb54192d7559f20e80e43ac395ded44a85765ed216d3a134608af517878388ab"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.17/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7074adf7a2c87603b0428f9dbfb7b14c89da490cd5d7ca9f59d2fd5f63c22ac6"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
