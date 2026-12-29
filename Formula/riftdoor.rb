class Riftdoor < Formula
  desc "Post-quantum private network for all your devices"
  homepage "https://riftdoor.com"
  version "0.3.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/riftdoor/releases/download/v0.3.2/riftdoor-aarch64-apple-darwin.tar.gz"
      sha256 "6364726faf84e149373e525f32de46d78c95e56d5c7e86f15cd12bab6c7fb817"
    end
    on_intel do
      url "https://github.com/backmeupplz/riftdoor/releases/download/v0.3.2/riftdoor-x86_64-apple-darwin.tar.gz"
      sha256 "da18385d0e97a61aeb9a0c63614524350b7639787290f14c8f853856e31e9238"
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
