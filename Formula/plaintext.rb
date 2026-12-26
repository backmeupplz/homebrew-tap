class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.22"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.22/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "6d512723bbed65348a1db3749a7906311b4f3103c9a246c4a6d9543e49c319af"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.22/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "a60859a704d08cf08f45a27007601052192f09a6da46cc9dcfc7e620e91b9cf2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.22/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc3bd51bda1a3f7ce5802e4d487e301fdab97221c318a645a14a79f49a30871d"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.22/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "74427c37e8d8eaa6d73b72eec5b4329f87ab489311a0c0ec995c73351bed7663"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
