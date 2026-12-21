class Plain < Formula
  desc "Compile, test and deploy EVM smart contracts"
  homepage "https://getplain.org"
  version "0.6.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/plain/releases/download/v0.6.0/plain-aarch64-apple-darwin.tar.gz"
      sha256 "e4a057e8f3fbc89773f4da201972969b36e0d721a1ee1fbc549e17566cf9953d"
    end
    on_intel do
      url "https://github.com/backmeupplz/plain/releases/download/v0.6.0/plain-x86_64-apple-darwin.tar.gz"
      sha256 "117a0ad17f6c1b43f08b37faaa261839b06902cfb1deb5975fce874f477bb31c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/backmeupplz/plain/releases/download/v0.6.0/plain-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ee33906fa84bfcf71608b45318a7fe2c236b746a1c2a5e91b618454233e650d"
    end
  end

  def install
    bin.install "plain"
  end

  test do
    assert_equal "plain #{version}", shell_output("#{bin}/plain --version").strip
    system bin/"plain", "init"
    assert_path_exists testpath/"test/Counter.t.sol"
  end
end
