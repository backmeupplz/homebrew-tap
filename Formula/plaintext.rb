class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.11"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.11/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "d8411cf4fbcb08e430fea94d6a41a59ae6084d1722c9abc29a07df2acc41bbde"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.11/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "f97c1609e9593233a7b78279c651f2b287952917d8a7d591621ec235b953deac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.11/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "01681db5ee7e558f3e451313751386103ee74b223bc4fca9a5abd76cd68c4a6b"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.11/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "643dfaec69ff372787ceba7df17fb293aad2028cb8c3172463e7655764b7ac78"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
