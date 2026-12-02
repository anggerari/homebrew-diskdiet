cask "diskdiet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-beta.7"
  sha256 arm:   "4e6ee82dd9cf83ffb187fccb50d8c3cc4ea4a948f3207991f4ced1cc3b67e6f2",
         intel: "15892e6eb882e935d3248603ba4079b9e2f9e69295eefb185f189fd6c75abb2b"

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
