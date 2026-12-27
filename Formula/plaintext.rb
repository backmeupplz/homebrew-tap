class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.24"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.24/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "e60c0bfe16950b1c0fba064932d3c65437f000dc6ed0a77f547cf9724107f26c"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.24/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "149a2a72828e49041b37828951e3b5f007d73f0376323d90da9918952ecd6fd5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.24/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4c7d315a1cf5d6cd300b0aa2c42dbf4f2dd2e281b717d428c9772cf13e404217"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.24/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8c67d937458ae1563f222979a375af01ff8b3497b2e588fd7bc2b1067f54649b"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
