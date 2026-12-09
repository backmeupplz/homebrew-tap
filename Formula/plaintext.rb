class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.6"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.6/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "1143eb696373f523422ee21c69c4665555e209f84d62c8e0aeb7fd80c28d5af0"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.6/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "5055897cf1fcee861a352628b4fd1006fdb439f70599863c3255282d951a1b23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.6/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c13ca31f437127d117ded50c9833ea80901b10a184ef6f597475c029ade9cab4"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.6/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1ba9363ad3ed74199aec70f5fa1ef30356eb88869ab1be29b3de529874e6d26f"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
