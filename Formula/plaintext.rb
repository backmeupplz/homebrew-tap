class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.37"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.37/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "2ee9be1a0409504dba186c08734b25bc9ebc5ed38e9952db7ed2ee238bfa413b"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.37/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "0c1778865e8e7236cc9262c8648334a1c651f84d7993ef428a813a6b98215799"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.37/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "62a4e501401f66cf2f660ed121b6451911db5831f51bcde5377c68641844b292"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.37/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20337de0ab01fdad591cd5c45d16ef8c82f675244fa84433fa73b031cc281887"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
