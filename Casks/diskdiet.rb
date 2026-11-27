cask "diskdiet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-beta.3"
  sha256 arm:   "801ac8b9bc739fea200a7cb6e08197282504cc6edd3d63f9a5418a4dc7dc5cc1",
         intel: "893ca0391232de987296fb77bf4e99d512d6031261d7bc799a3618e00d9c17a3"

  url "https://github.com/anggerari/diskdiet/releases/download/v#{version}/diskdiet-app-v#{version}-#{arch}-apple-darwin.zip"
  name "Disk Diet"
  desc "Put your storage on a diet: clean dev junk, caches and Docker leftovers"
  homepage "https://github.com/anggerari/diskdiet"

  depends_on macos: :big_sur

  app "Disk Diet.app"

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
