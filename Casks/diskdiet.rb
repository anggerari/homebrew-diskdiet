cask "diskdiet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-beta.6"
  sha256 arm:   "7dbef186ab5669a0fd17b45975ffb5ebf432f8760cb663db655b0c9bbd1b5d84",
         intel: "9dbb881c8c3cf1a6756e3018cfd5bd9f38fd3da91be71f485714ef5ca2e08085"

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

  # Background jobs and the menu bar login item point into the app; remove
  # them on a full uninstall (brew uninstall --zap).
  zap launchctl: [
        "dev.diskdiet.agent",
        "dev.diskdiet.alert",
        "dev.diskdiet.menubar",
      ],
      trash:     [
        "~/.config/diskdiet",
        "~/Library/Application Support/diskdiet",
        "~/Library/Logs/diskdiet.log",
      ]
end
