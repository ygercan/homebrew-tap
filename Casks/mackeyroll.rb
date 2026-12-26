cask "mackeyroll" do
  version "1.0.1"
  sha256 "46366fd1adabbde6fdcf12f28d574217a7b011740f0ff5ce30963e1c2d0cc798"

  url "https://github.com/ygercan/MacKeyRoll/releases/download/v#{version}/MacKeyRoll-v#{version}.zip"
  name "MacKeyRoll"
  desc "FL Studio-style live scale highlighting overlay for Logic Pro and GarageBand"
  homepage "https://github.com/ygercan/MacKeyRoll"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "MacKeyRoll.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/MacKeyRoll.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.ygercan.mackeyroll.plist",
  ]

  caveats do
    unsigned_accessibility
  end
end
