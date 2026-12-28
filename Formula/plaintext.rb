class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.28"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.28/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "3a98956d160ce99f047fbd9b75860f68e5becc5892fd18a2103111b4391fab33"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.28/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "2ffcf8a90f53c6783b1e53589b673302b20098104cadfc276732741683a448d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.28/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "03dc713221d5a49e5d0d4ce548dc60b3da0dabaa4ba21c70addb88c478add080"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.28/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08008cb51e85feaf9550a9a14259bd8e5a63c7180a779f1721cc98da3b38c65b"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
