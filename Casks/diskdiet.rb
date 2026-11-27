cask "diskdiet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-beta.1"
  sha256 arm:   "04beb25de8d92054f1c5b1e7ade964e24804d2b030ca0e630f0247dfeebf84d8",
         intel: "e30e694cbe93215b55a37e5fb53737a0a8078310b84b48de28b0190406f7949e"

  url "https://github.com/anggerari/diskdiet/releases/download/v#{version}/diskdiet-app-v#{version}-#{arch}-apple-darwin.zip"
  name "diskdiet"
  desc "Put your storage on a diet: clean dev junk, caches and Docker leftovers"
  homepage "https://github.com/anggerari/diskdiet"

  depends_on macos: ">= :big_sur"

  app "diskdiet.app"

  # The app is not notarized yet (beta); let it open without a Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/diskdiet.app"]
  end

  zap trash: [
    "~/.config/diskdiet",
    "~/Library/Application Support/diskdiet",
    "~/Library/Logs/diskdiet.log",
  ]
end
