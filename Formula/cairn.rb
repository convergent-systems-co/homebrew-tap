class Cairn < Formula
  desc "Track decisions, blockers, and follow-ups with an audit trail"
  homepage "https://cairn.convergent-systems.co/"
  version "0.1.42"

  on_macos do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_arm64.tar.gz"
      sha256 "fc9ad562e25881d8341263b47c60e9e654512ebbbc07424ad15450ffa6ba7f22"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_amd64.tar.gz"
      sha256 "c08e7f3b33c72784d84917a2b25e5794b8785afeccc3c575d3525af1b187e76e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_arm64.tar.gz"
      sha256 "6cea5edc133bc7f29bd23c21472902b7de8bcb0e77f91bfd84fba5082ee60b4f"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_amd64.tar.gz"
      sha256 "e7f3b59d1777e74b6f45df1f6fe37bf46e73f15670508e46b5d15d7891fb24de"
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
