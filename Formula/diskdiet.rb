class Diskdiet < Formula
  desc "Put your storage on a diet: clean node_modules, build artifacts, caches and Docker"
  homepage "https://github.com/anggerari/diskdiet"
  version "0.1.0-beta.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.5/diskdiet-v0.1.0-beta.5-aarch64-apple-darwin.tar.gz"
      sha256 "a0107eed1c22cbecc3a1220e577749f356b4ff263a7df566a81411c761c5fab5"
    end
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.5/diskdiet-v0.1.0-beta.5-x86_64-apple-darwin.tar.gz"
      sha256 "48109597df70f7d7a97d630ddc21f3f4416740be3e3483af3b25de9241c130f8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/anggerari/diskdiet/releases/download/v0.1.0-beta.5/diskdiet-v0.1.0-beta.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4feb883df318313e51fa6e8e728473bd5680a6fa95024541d280f6fce5f558a9"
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
