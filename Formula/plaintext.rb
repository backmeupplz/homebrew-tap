class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.19"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.19/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "8275708cb8d722497ea5052502976362c544a50891f250ca421c022e7dbc030f"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.19/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "77c2e621aa10debfbb31b909aa6355204003df1f475d4d3aaeab9b5817dc96d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.19/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e37e16e1558fde4131c209e1bb074e1b6a34d4518b1cd10506c929c99f803aca"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.19/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "677e1b8cca5ddfa2279a9fb734376f8f6712f5b3353c0a8a59dd0f75ef04c1ed"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
