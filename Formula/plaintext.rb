class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.7"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.7/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "41ea249c660fae3bd24a5cd90ab4847ac9273cbfd22a67f628de7c4c8d674c1f"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.7/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "ea8a3f146afcb6c33a2e93670a46c74a10ba244c49ca0149975b624fc2bebcff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.7/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "05423b27b5cec546cc63e0bb440b275f9672415802d5e36be0c230b3173540fe"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.7/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba4219e1668c306727ae40bc68059eab478e28ae49368a7bd2f40784f3c262fd"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
