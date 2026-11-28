class Diskdiet < Formula
  desc "Put your storage on a diet: clean node_modules, build artifacts, caches and Docker"
  homepage "https://github.com/anggerari/diskdiet"
  version "0.1.0-beta.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.4/diskdiet-v0.1.0-beta.4-aarch64-apple-darwin.tar.gz"
      sha256 "ba9bc75faf3f1d046663f2b520473951523035add012320a4005e21858f126de"
    end
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.4/diskdiet-v0.1.0-beta.4-x86_64-apple-darwin.tar.gz"
      sha256 "30c9344cef3ff8ad0c0c6424dbb2305ac20812cc518b34babace550b9676eb7f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.4/diskdiet-v0.1.0-beta.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d37f78516e315a0396fafbd6a94e949f46e3a1a4590d7c35d23797bd11a6ff5"
    end
  end

  def install
    bin.install "diskdiet"
    bin.install "diskdiet-gui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diskdiet --version")
  end
end
