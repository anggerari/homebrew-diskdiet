class Diskdiet < Formula
  desc "Put your storage on a diet: clean node_modules, build artifacts, caches and Docker"
  homepage "https://github.com/anggerari/diskdiet"
  version "0.1.0-beta.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.3/diskdiet-v0.1.0-beta.3-aarch64-apple-darwin.tar.gz"
      sha256 "df0dde9be1cd1bf29600d4208031312aec4fd2dbd346e28eae7ea5092215e037"
    end
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.3/diskdiet-v0.1.0-beta.3-x86_64-apple-darwin.tar.gz"
      sha256 "7e994b079a9fb61bb7d59e55c03b34670cdfd5dada7f4f5b1f91efbc3efa5e28"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.3/diskdiet-v0.1.0-beta.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae64c1159c7edc43240c6303632a952c8d7e463448a7727d587fc16119ad0d11"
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
