class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.18"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.18/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "13d99c7b6d871b570be8ca6f3a306c493ad957db0b37298f1c836f9f1f4c90fb"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.18/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "a2c8853ae0e0f44ea185fd44101b971e958e1d38a0a329fee178b3b5af4489ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.18/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11cb5cedeeafa9b10f8cf6d873dda4dee7178c569c54af4102e452c51e202650"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.18/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45a83b0d0f573f16b11b965b87b5ce7e81250e14d52a4894cb2ff980b73f2ce8"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
