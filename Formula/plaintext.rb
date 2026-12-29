class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.32"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.32/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "24606a01bbd5153cfedd0c467686b22e54a3c40c55358cdd9cfdbfc141a7151b"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.32/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "1e46966b7ec08990e8ef2f8a01fd4311dd1005890120995f84974d46d12466fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.32/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec0999af5ee24dff7abf79b0cca9e2542a6782f8a7b98f7bbe9ee8827b04e3ff"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.32/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "16ca7533f544370c0775279e642602a6b504b8c71c046b4008b7b66e486dd82e"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
