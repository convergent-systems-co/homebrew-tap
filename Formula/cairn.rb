class Cairn < Formula
  desc "Track decisions, blockers, and follow-ups with an audit trail"
  homepage "https://cairn.convergent-systems.co/"
  version "0.1.32"

  on_macos do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_arm64.tar.gz"
      sha256 "3215820ab63a71b7fbff350fcf8849f05c52200c04c80a4788bf185c9da76ba7"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_amd64.tar.gz"
      sha256 "d11a14f25241a4f0d5655d8ec66228e121f3aef74fa85e5d7ca929d0603e696c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_arm64.tar.gz"
      sha256 "8483e84ff4717bc4cc5c9d017c2e18cc637234b24d7357b0047115aed73effe7"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_amd64.tar.gz"
      sha256 "3894f455f5082958e3e10edf03b7f16bf740c3c614b1f47d745d2bb3e6a52674"
    end
  end

  def install
    bin.install "cairn"
  end

  test do
    ENV.delete("CAIRN_URL")
    ENV["CAIRN_DB"] = testpath/"cairn.db"
    ENV["CAIRN_ACTOR"] = "human:tester"
    ENV["CAIRN_SPACE"] = "brew-test"
    assert_equal version.to_s, shell_output("#{bin}/cairn --version").strip
    system bin/"cairn", "init"
    system bin/"cairn", "add", "--key", "proof", "--kind", "decision", "--waiting-on", "human:tester", "Verify Cairn"
    assert_match "Verify Cairn", shell_output("#{bin}/cairn brief")
  end
end
