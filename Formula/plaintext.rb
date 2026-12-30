class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.34"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.34/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "195236b0ab023219045742064bca5d6917c4599cd5ad124446cb4af4f0f83504"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.34/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "19ddd5312f8f3a9f580fb6b6c395cadd553821e0f5ea0381de796f1512327614"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.34/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a41c9dce5799aa88cc6e9055b9c04e3721f1fed81da9557ee485954181300aa6"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.34/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "12badb8c30d3174261c29de638229d819c646561845e8d73bd5f93f65471f9f7"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
