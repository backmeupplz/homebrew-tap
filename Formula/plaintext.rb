class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.20"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.20/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "f5b20c51cc9e0ab0f5e4770a537dd676c8e70fd20d9c5fed993e22f79612d556"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.20/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "04915c6dfa91e7efeaeac273398b15ba9ddd5d7ded0d3a27fea0ec91393cd94b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.20/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "137949928fa035a8dfa50bcf42e0d24a1fd4b26f6a4d9f10818be67641e33126"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.20/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2fcc340b7b9e885e81d0459ab01928c329bf998e18f4607b4f24bdc4c357b7a9"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
