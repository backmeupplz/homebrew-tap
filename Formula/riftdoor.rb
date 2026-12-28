class Riftdoor < Formula
  desc "Post-quantum private network for all your devices"
  homepage "https://riftdoor.com"
  version "0.3.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/backmeupplz/riftdoor/releases/download/v0.3.0/riftdoor-aarch64-apple-darwin.tar.gz"
      sha256 "43b73958ad6c6ce2dbff4ac61b1243675169cc5af4382a86c5f829a79c0d4d0c"
    end
    on_intel do
      url "https://github.com/backmeupplz/riftdoor/releases/download/v0.3.0/riftdoor-x86_64-apple-darwin.tar.gz"
      sha256 "b5c59a5f994eb5e2dc5e3e6e90bca0d6c673dbaad2a7711378cf75195f881696"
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
