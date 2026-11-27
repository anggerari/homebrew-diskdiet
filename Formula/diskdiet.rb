class Diskdiet < Formula
  desc "Put your storage on a diet: clean node_modules, build artifacts, caches and Docker"
  homepage "https://github.com/anggerari/diskdiet"
  version "0.1.0-beta.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.2/diskdiet-v0.1.0-beta.2-aarch64-apple-darwin.tar.gz"
      sha256 "68316c26bec09dd31d3ca682863ac1c3beba7d694701b19262114c14f968b776"
    end
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.2/diskdiet-v0.1.0-beta.2-x86_64-apple-darwin.tar.gz"
      sha256 "1e9ce6c9405ac78aae4800fc19f7f76096a96beaeddeabdc909f2eb6d92eb59c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.2/diskdiet-v0.1.0-beta.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a611f21216b262f74736112a3242a885fd393dee3a3bbeb7e425149fffe2c44"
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
