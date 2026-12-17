class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.10"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.10/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "6aecb2dcb87b4b4ebdb57e3d101c814ff2db103bb0ffd43dc305dc62c68d5bf5"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.10/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "ac5d28b9dbb172bd7429040b8a3867d49db6649285ebb3ee564f4ff929c6ae7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.10/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b0928a4ff6dcc8ced92b7729e0638e353dfe21d36a2579437fe8d09238523abb"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.10/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63479dc0324514123d8439217df54273434a52bbfc3ed1629d6fae23dd983e5e"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
