cask "diskdiet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-beta.4"
  sha256 arm:   "9a734d41f7936aeff838ce24467490167a1ae821fbd29fdcc91226fc5cd2ad29",
         intel: "27be68a6d2e08beae7452fe3be70e84185633d638a986c02cf799421eb7d79bd"

  url "https://github.com/anggerari/diskdiet/releases/download/v#{version}/diskdiet-app-v#{version}-#{arch}-apple-darwin.zip"
  name "Disk Diet"
  desc "Put your storage on a diet: clean dev junk, caches and Docker leftovers"
  homepage "https://github.com/anggerari/diskdiet"

  depends_on macos: :big_sur

  # The app and the `diskdiet` CLI ship together. Install this cask OR the
  # diskdiet formula, not both: they would both link bin/diskdiet.
  app "Disk Diet.app"
  binary "#{appdir}/Disk Diet.app/Contents/MacOS/diskdiet"

  # The app is not notarized yet (beta); let it open without a Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Disk Diet.app"],
        must_succeed:   false,
        writable_paths: ["Disk Diet.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/.config/diskdiet",
    "~/Library/Application Support/diskdiet",
    "~/Library/Logs/diskdiet.log",
  ]
end
