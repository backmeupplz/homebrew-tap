class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.13"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.13/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "4ca4f4d9b6d4e04dbaaed9c05cdab63a10a8b25f05a028ea66c38a6b5008dbfc"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.13/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "8601605a318fd822f2335b3af08b761b9c8f63f952e050aa1576331f43f07672"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.13/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bd2f42bfead1a7c90407ab94fc9122c8e2f3cd5de0194acbcdd8689d49de8906"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.13/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e11e2a83d9479c5175c1c02a1cfaae4bcfc3e1c315f34231797bb468ff3d3c62"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
