cask "maccleanlock" do
  version "1.0.1"
  sha256 "42cc3a47fd2e04c4940d8aec3cf501476b13dcd4042f03e9ac9ae3b377c879a5"

  url "https://github.com/ygercan/MacCleanLock/releases/download/v#{version}/MacCleanLock-v#{version}.zip"
  name "MacCleanLock"
  desc "Temporary keyboard, trackpad, and mouse lock for cleaning your MacBook"
  homepage "https://github.com/ygercan/MacCleanLock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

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
