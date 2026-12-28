class Riftdoor < Formula
  desc "Post-quantum private network for all your devices"
  homepage "https://riftdoor.com"
  version "0.3.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/riftdoor/releases/download/v0.3.1/riftdoor-aarch64-apple-darwin.tar.gz"
      sha256 "40561a4d873632fc891fa063e9dd6a22caf53f3f878dee6cec54d77c29fa8e3d"
    end
    on_intel do
      url "https://github.com/backmeupplz/riftdoor/releases/download/v0.3.1/riftdoor-x86_64-apple-darwin.tar.gz"
      sha256 "b53417006d9b556ef211d744576c864f3f5b07e22c021c97c34d2f77df0be48d"
    end
  end

  def install
    bin.install "riftdoor"
  end

  def caveats
    <<~EOS
      Join your network, then have Riftdoor run in the background:
        sudo riftdoor signup    (or: sudo riftdoor login)
        sudo riftdoor install
      It runs its own copy, so run the second one again after an update, and
      `sudo riftdoor uninstall` before you uninstall this.
    EOS
  end

  test do
    assert_equal "riftdoor #{version}", shell_output("#{bin}/riftdoor version").strip
  end
end
