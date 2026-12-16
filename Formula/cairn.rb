class Cairn < Formula
  desc "Track decisions, blockers, and follow-ups with an audit trail"
  homepage "https://github.com/convergent-systems-co/cairn"
  version "0.1.15"

  on_macos do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_arm64.tar.gz"
      sha256 "6e1116dbda31040e129b6856d31d8890366787f66dbd34891a2f2c6fa9199671"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_amd64.tar.gz"
      sha256 "5c17ed8fc0a49ddb43261543a74c5116f622647a27c7aa4f793a0b00fb70b3e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_arm64.tar.gz"
      sha256 "1526180fac34b7c61fe04ebbbd97e51395479b6ca9041cb62337f53edfe8d7f0"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_amd64.tar.gz"
      sha256 "f11c7194feff010dea91f01b47a20f185dcf321325849e4107d0d0ef01261841"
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
