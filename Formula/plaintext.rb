class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.15"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.15/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "e04029f04e53b457cdf24b25bcd9aa996e55c3cf5962faa5752cf90bfe8c4389"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.15/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "decf3c4c318030aad2ded21d020a6db436f8fe70decb170dbc1ccd6481babdaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.15/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8548ab8057b4e5b04ee5f6b2ef3f3ae4fc741492e0be939ab047006c7efaff97"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.15/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ba271ebc55075996ce4e8f81e1a492ec2b40df5f5957da2476f00645b1e1dc3"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
