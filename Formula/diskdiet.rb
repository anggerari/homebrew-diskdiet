class Diskdiet < Formula
  desc "Put your storage on a diet: clean node_modules, build artifacts, caches and Docker"
  homepage "https://github.com/anggerari/diskdiet"
  version "0.1.0-beta.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.8/diskdiet-v0.1.0-beta.8-aarch64-apple-darwin.tar.gz"
      sha256 "0efd75e50785295d7abb5a4d3fe379968c3a65e879eafeabde08b93f3dfefaae"
    end
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.8/diskdiet-v0.1.0-beta.8-x86_64-apple-darwin.tar.gz"
      sha256 "9e34c1ec6d525b005ddc544239027579fd13add7f1b1b7dc11f028527fb50111"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.8/diskdiet-v0.1.0-beta.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e5771ec4135e4b52ad99919d67066e8fc7f5595ccf4a6aea824cfc0f6cf3302"
    end
  end

  def install
    bin.install "diskdiet"
    bin.install "diskdiet-gui"
    bin.install "diskdiet-menubar" if File.exist?("diskdiet-menubar")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diskdiet --version")
  end
end
