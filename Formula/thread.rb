# typed: false
# frozen_string_literal: true

# Thread is the Obsidian-backed memory and resume CLI formula.
class Thread < Formula
  desc "Obsidian-backed memory and resume CLI for AI-assisted work"
  homepage "https://github.com/convergent-systems-co/thread"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/convergent-systems-co/thread/releases/download/v0.1.7/thread_0.1.7_darwin_arm64.tar.gz"
      sha256 "c68e5bf1cc3bd561c1f1172e69e03536c7d97b079b651667588fec26483e6358"
    end
    on_intel do
      url "https://github.com/convergent-systems-co/thread/releases/download/v0.1.7/thread_0.1.7_darwin_amd64.tar.gz"
      sha256 "97f5529583e84099d92af24ad37edd6747981f079cd0c519e1ef8db26d96d6ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-systems-co/thread/releases/download/v0.1.7/thread_0.1.7_linux_arm64.tar.gz"
      sha256 "4e0c7e8485c3f2c009579e01548a1c2fb4334f72ebcf84b4d2e1717d44588599"
    end
    on_intel do
      url "https://github.com/convergent-systems-co/thread/releases/download/v0.1.7/thread_0.1.7_linux_amd64.tar.gz"
      sha256 "a3b542db8ad7b4a6086f85d0c25906071bc44eef165e10082550f78ef8396134"
    end
  end

  def install
    bin.install "thread"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/thread --version").strip
    system bin/"thread", "--vault", testpath, "capture", "Storage location check"
    assert_predicate testpath/"Thread/.items", :directory?
    refute_path_exists testpath/"Thread/Items"
  end
end
