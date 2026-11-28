cask "diskdiet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-beta.5"
  sha256 arm:   "b874ff6ea066f9b7b45cd764c18d2475f56ea280ab565c7c38f600bf01157808",
         intel: "0bc95c2b46af11c4ef804a57028e8091a2cfffd7fdabf6fdfd9fcae7f04d51cb"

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
