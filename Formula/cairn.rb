class Cairn < Formula
  desc "Track decisions, blockers, and follow-ups with an audit trail"
  homepage "https://cairn.convergent-systems.co/"
  version "0.1.34"

  on_macos do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_arm64.tar.gz"
      sha256 "cc8bb1d2ddb9cf9c3d8ed6b891ffda19b9d58b386b68cb4565feef776ea95af3"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_amd64.tar.gz"
      sha256 "4b059038982abdef58a8aa4c972196bc3a52c0aa5e4940bb4dfed3e3dba83ad6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_arm64.tar.gz"
      sha256 "f23caebc42f736b92be8f07b17df2e904c25a5a2f1be5d23f6a9be62ec74f650"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_amd64.tar.gz"
      sha256 "4b9b9543b6c2047fb52a9a0abbfbae5a0c490e15bf4520331d1c11373ab6c233"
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
