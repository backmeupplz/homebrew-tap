class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.26"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.26/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "ae0e0621605bab102b522bc548ce343fbfcbe96479e041f3bcda12028d6f3765"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.26/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "0e1df44bf9320b346ea170a917048a86dc9510a55287d257e4ba455e75c48dd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.26/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67363c08ec82e11404446f74c1250dd2ccdfeb98b2bb57433cc8f3fc9ef2f4dd"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.26/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "590b4141c0a5abf235610d52271eec6cddbb5c2a13a20045e655bc7e8102d438"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
