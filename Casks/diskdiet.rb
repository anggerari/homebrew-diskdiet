cask "diskdiet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0-beta.2"
  sha256 arm:   "29d7e7e1e573b9787a0bdb55659d7120dfe4801065f7a4fe5c00794fbaad269d",
         intel: "b48f08d8612c327f141d6749da45d61d44f52f4f7ba784920d79a5c7e3c57ba7"

  url "https://github.com/anggerari/diskdiet/releases/download/v#{version}/diskdiet-app-v#{version}-#{arch}-apple-darwin.zip"
  name "diskdiet"
  desc "Put your storage on a diet: clean dev junk, caches and Docker leftovers"
  homepage "https://github.com/anggerari/diskdiet"

  depends_on macos: :big_sur

  app "diskdiet.app"

  # The app is not notarized yet (beta); let it open without a Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/diskdiet.app"],
        must_succeed:   false,
        writable_paths: ["diskdiet.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/.config/diskdiet",
    "~/Library/Application Support/diskdiet",
    "~/Library/Logs/diskdiet.log",
  ]
end
