class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.4"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.4/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "a6299dc981b5d896c6bcc79efa0b5c6fa14e380cd19802c5cc4fe0eca89b3e26"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.4/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "545dc0ce7fc6ab1a13ddc557f790f5f2904ec5c3d1de65594e9686ef731de704"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.4/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d7e5f9c6baedf9e4a58b63a4baa908910e7fa9b8c838219559cac83d20cfb0b9"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.4/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "06407405bbe254367ec6844d604d4b7abd341eaaa68e75ca1e416d1776740686"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
