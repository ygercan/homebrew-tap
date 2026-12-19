cask "mackeythock" do
  version "1.0.0"
  sha256 "f209c5a64078842557b6c4c3c677b56d224805331234542df8c9eec27a0260c5"

  url "https://github.com/ygercan/MacKeyThock/releases/download/v#{version}/MacKeyThock-v#{version}.zip"
  name "MacKeyThock"
  desc "Studio-recorded mechanical keyboard sound effects for macOS"
  homepage "https://github.com/ygercan/MacKeyThock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "MacKeyThock.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/MacKeyThock.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/MacKeyThock",
    "~/Library/Preferences/com.ygercan.mackeythock.plist",
  ]

  caveats <<~EOS
    MacKeyThock requires Input Monitoring permission to trigger sounds locally:
      System Settings → Privacy & Security → Input Monitoring → enable MacKeyThock

    Because builds are ad-hoc signed, after upgrading you may need to toggle
    MacKeyThock off and back on (or remove it with − and re-add it) in
    Input Monitoring settings, then relaunch.
  EOS
end
