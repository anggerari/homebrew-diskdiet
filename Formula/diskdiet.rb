class Diskdiet < Formula
  desc "Put your storage on a diet: clean node_modules, build artifacts, caches and Docker"
  homepage "https://github.com/anggerari/diskdiet"
  version "0.1.0-beta.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.7/diskdiet-v0.1.0-beta.7-aarch64-apple-darwin.tar.gz"
      sha256 "4817a8abd9b9063b3d75bced489847c6354b636db9fb5862db8c28e98ae34106"
    end
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.7/diskdiet-v0.1.0-beta.7-x86_64-apple-darwin.tar.gz"
      sha256 "122509602bd93bc1f788836e5b8e239162bf7e6572aa45b15a304c22b76a86e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.7/diskdiet-v0.1.0-beta.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29dc352de752cf066729145afd639982dbd84b894045304757043c609aa933ba"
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
