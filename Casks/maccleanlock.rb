cask "maccleanlock" do
  version "1.0.0"
  sha256 "da3adc25b996d58cc6b8b060a02307f9b47525cede1947cc5059e46a81668ab0"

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
