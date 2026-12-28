class Riftdoor < Formula
  desc "Post-quantum private network for all your devices"
  homepage "https://riftdoor.com"
  version "0.1.3"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/riftdoor/releases/download/v0.1.3/riftdoor-aarch64-apple-darwin.tar.gz"
      sha256 "488d8cfa3d49f67663e70fc37f13e943dc1ad5e35f6d9c00f521d6acea8d4d56"
    end
    on_intel do
      url "https://github.com/backmeupplz/riftdoor/releases/download/v0.1.3/riftdoor-x86_64-apple-darwin.tar.gz"
      sha256 "9d8053c42d5da47d3b60c4f3a88f8e544f3b5566bcd1833a4f2c4de5e1a67d82"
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
