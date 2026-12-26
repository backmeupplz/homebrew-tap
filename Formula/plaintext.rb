class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.23"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.23/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "448c49192360b44c539cac09c46138d64e256be7213b1bc1aed90c29be864b1c"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.23/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "da2c5755a2a652a5d522f4526cf08b5a8181834ceb991ae6c89c7ee761fa9a6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.23/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3dc401eba74ddd85e5fdbb6ce071992479b0253e1784de65dd56011dd5c08245"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.23/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b26077c48ad80c43ff11250d76af5b33db87dac4d3892f19326c0f529c58e7a9"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
