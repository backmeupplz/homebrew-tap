class Plaintext < Formula
  desc "Post-quantum, end-to-end encrypted password manager: CLI and MCP server"
  homepage "https://getplaintext.org"
  version "0.1.12"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.12/plaintext-aarch64-apple-darwin.tar.gz"
      sha256 "6277846249ee1735824f4ada8d66b1473749b2883766b06d57dba7adc72854da"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.12/plaintext-x86_64-apple-darwin.tar.gz"
      sha256 "cd4615a65cc4e31afcdde8ed394d098143470258e7e7ded913e2cbfb42271559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.12/plaintext-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8e9c09d727283ebdd48243f13f20e7f028c90cae1b12950f3b845e8c60e1fdfe"
    end
    on_intel do
      url "https://github.com/backmeupplz/plaintext/releases/download/v0.1.12/plaintext-x86_64-unknown-linux-musl.tar.gz"
      sha256 "779b23380e8dbe98bd2b8783fbea43f4e48ca719d3007556bb9cbe66ea05d6c9"
    end
  end

  def install
    bin.install "plaintext"
  end

  test do
    assert_equal "plaintext #{version}", shell_output("#{bin}/plaintext --version").strip
  end
end
