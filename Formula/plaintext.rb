class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.30"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.30/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "0e3c31fd5f8244259859c69d53534ed0016f13853d6c94f24d2764f3c57deb4d"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.30/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "a7a26500723a90871041dab7ad4878b16af7bafb9285bf9cd75f9168ec1fbbb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.30/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e81f25c20dd3df569d3ecf159f1f08739d058ee7d4498b79e8fa67c46c3f3800"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.30/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ca49c47b8cb805493c2a2431e044120f0bd26ebaae800a59edafe77cdb3dcdd3"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
