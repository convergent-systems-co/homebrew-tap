class Cairn < Formula
  desc "Track decisions, blockers, and follow-ups with an audit trail"
  homepage "https://github.com/convergent-systems-co/cairn"
  version "0.1.10"

  on_macos do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_arm64.tar.gz"
      sha256 "1626f61ed8ba74f61cfb50e0a7f955bed60974edcb0f6ea2006dd1af92eb0e0f"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_darwin_amd64.tar.gz"
      sha256 "e17c98503f4b8a89716a884e693365feeb0b892f5211d605b14f60320b93ec4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_arm64.tar.gz"
      sha256 "d4a0a278bca35b449782b26eed6e8882dc1ea8c0b9999dee86b7049794d103e9"
    end

    on_intel do
      url "https://github.com/convergent-systems-co/homebrew-tap/releases/download/cairn-v#{version}/cairn_#{version}_linux_amd64.tar.gz"
      sha256 "a9e3b843a4eef2b83b2af4fa15eecea01b8b00b570ae338da6ca2e3dfc4025c7"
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
