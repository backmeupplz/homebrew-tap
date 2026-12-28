class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.29"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.29/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "7f95188a32b3e76a17a946690835afbfd463f9068d36c3cc31ba30013c0394d1"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.29/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "e43f62c9b836d1d1407ce00d5e82ab395666dfee283585135e2f248aec0d4599"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.29/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb308fa7f1aef7856ec9d4d9411d609e3e2a75c1d459a74d55c70233b6ef354d"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.29/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "378c0b076aeaf2417e37e5fd25be64f9c1027ad6af0241e709cb6bbc0caf4b97"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
