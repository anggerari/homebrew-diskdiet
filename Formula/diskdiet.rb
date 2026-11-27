class Diskdiet < Formula
  desc "Put your storage on a diet: clean node_modules, build artifacts, caches and Docker"
  homepage "https://github.com/anggerari/diskdiet"
  version "0.1.0-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.1/diskdiet-v0.1.0-beta.1-aarch64-apple-darwin.tar.gz"
      sha256 "2ce9e0da690fe27fa9bd046502b67d18f3c469a1d5a0c7f3e61cbad0229d58e7"
    end
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.1/diskdiet-v0.1.0-beta.1-x86_64-apple-darwin.tar.gz"
      sha256 "947864f0cf2b0e8ab8679db06da0c840d4b3a6c75853faf0708c58830ffd7cd6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.1/diskdiet-v0.1.0-beta.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f2ee0aa40d0b7a5dd96c427dbd817b902622ad1f405e8eeb619b4c22c8899fa"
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
