class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.25"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.25/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "88a7dbe59d229aded194bf86aa2fb38cbc5c6e74cb9ca8b4653cc6deed3fe39f"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.25/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "a26f1191ecd8fdaeaf044cfe77a1f95e602add0487439017b07aafe3f5ddab50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.25/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3da6e67c169b72ff2d11d70012d3d407f6e4337173bb3f5d4c9265325efab917"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.25/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63e7ddef0b734aca903189ce95f84a8bb85a94e2c05f0f7d267bd4608179f8bb"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
