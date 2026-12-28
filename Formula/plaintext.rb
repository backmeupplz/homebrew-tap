class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.27"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.27/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "7f5bcddb234bb2d42d4159dd2543b4a1646ed1b2c455f611c756b6cee62b6374"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.27/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "0a88cb533fcff336cd2c28ca18de264678d61f46a6bc3206404557b4ea43d74e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.27/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "75a867b5a3e838c4bd8bc37a38450f4512c8e525566c475dd7009a195e930a9a"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.27/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6411451ac95e59d1710c74fc06c45b197a5a26d56884f11d901e2b6a58ba490a"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
