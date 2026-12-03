class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.3"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.3/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "1fe3cd30261354ebfadba1194dbb211c6bfc2a6029d6a9de7c89dea07197cb7a"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.3/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "2f229c254d1d9090fab939217283252be2fbe0f0553bf47497919ec5debebdb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.3/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a6bec58fd461b0d203339276a1991b7807a27acaf5e0341b3e21e209b35e17d2"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.3/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "26e713ce8783b3badc981eae83fb83f91ec3380543050641461af605bf3836a1"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
