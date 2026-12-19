cask "macfold" do
  version "1.0.0"
  sha256 "1a94969eaa73219aa4a36668ee933f9d1839b8ff23ed27b10e017f26b78a90b6"

  url "https://github.com/ygercan/MacFold/releases/download/v#{version}/MacFold-v#{version.major_minor}.zip"
  name "MacFold"
  desc "Lid-angle driven real-time Gaussian blur and display dimmer for Apple Silicon"
  homepage "https://github.com/ygercan/MacFold"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"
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
