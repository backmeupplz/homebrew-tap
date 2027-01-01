class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.36"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.36/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "b6d3b7ab16958be47fd7a618f8c695115d8549237966e1635f70167e9d727242"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.36/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "00977a6b9bd70fff0b5ab3d0c2eee3e6ccf67bb40c36ad32df5714162bfca1dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.36/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "16580a6311747656a46c82cb22dbe9921ffbe50077d8877513e00879c7a1598e"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.36/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aa96313cbcc03366c6dd8992a1238261bdd7ed3d1219d062a25c25ab1f7d9a16"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
