cask "macfold" do
  version "1.1.0"
  sha256 "69e613be0798eeca32f619f0e1bb30d2108069d6d7410a290fdf2d272258fe66"

  url "https://github.com/ygercan/MacFold/releases/download/v#{version}/MacFold-v#{version}.zip"
  name "MacFold"
  desc "Lid-angle driven real-time Gaussian blur and display dimmer for Apple Silicon"
  homepage "https://github.com/ygercan/MacFold"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "MacFold.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/MacFold.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.ygercan.macfold.plist",
  ]
end
