cask "maccleanlock" do
  version "1.1.0"
  sha256 "298c2e9e1ec71a4d5f35fb4e3e72d5a01d5e20612d34798a5597f6752897dea7"

  url "https://github.com/ygercan/MacCleanLock/releases/download/v#{version}/MacCleanLock-v#{version}.zip"
  name "MacCleanLock"
  desc "Temporary keyboard, trackpad, and mouse lock for cleaning your MacBook"
  homepage "https://github.com/ygercan/MacCleanLock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "MacCleanLock.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/MacCleanLock.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.ygercan.maccleanlock.plist",
  ]

  caveats do
    unsigned_accessibility
  end
end
