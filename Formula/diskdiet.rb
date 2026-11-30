class Diskdiet < Formula
  desc "Put your storage on a diet: clean node_modules, build artifacts, caches and Docker"
  homepage "https://github.com/anggerari/diskdiet"
  version "0.1.0-beta.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.6/diskdiet-v0.1.0-beta.6-aarch64-apple-darwin.tar.gz"
      sha256 "6cd1cdcc8e09db9c2c90fab50444d6eba148ce09cc3fdb4502a737e015e56105"
    end
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.6/diskdiet-v0.1.0-beta.6-x86_64-apple-darwin.tar.gz"
      sha256 "0da30655e80beecbb35997e16a3ab1efa4ba89f8b7bc9b8c5b1b5d55072a9da1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.6/diskdiet-v0.1.0-beta.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64ed9f6882ed19876d784080b12f555eb5f7e3704b65eebb209cef70b6345017"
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
