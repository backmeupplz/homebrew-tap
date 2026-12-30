class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.33"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.33/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "74f4b7d01209868334742b33e0beaaf88009e7b6ddd155923c30d665c50d8e81"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.33/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "33ecf99e782f9e91549217ad01e776ff31b44ffe732b2788526fdc65ce1e1d9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.33/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3e86dce881f42869f7717a46846d08695958de72e7586e5ec211077079ddbe0f"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.33/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0169a9f94a67cecaed92a4cd6af6441bd9a918a8d2fe34aa1c7746a16ee04d72"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
