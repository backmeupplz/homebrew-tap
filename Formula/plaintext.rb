class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.5"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.5/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "930724be3c8eedd3a5bc0ab0393dad3a118c42ff3931fcb25277ab01088b57b4"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.5/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "4eab009e187ccc143cad20d9ab283474754768fdd3282ca1ac0fc789af114e6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.5/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f1f500aab2dfacb1950b19c878f8b3dd745d17b0625bb4b04035c18bf4df0e2d"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.5/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38319dceae887213396a3e609bb542dd15339881b233d1b7ad3aa88b9eb5e430"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
