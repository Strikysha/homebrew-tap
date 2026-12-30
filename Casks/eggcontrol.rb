cask "eggcontrol" do
  version "1.0.0"
  sha256 "3749585813b173f9dd8021a680ca250e412bfa6d99027358f781736c92b417f1"

  url "https://github.com/Strikysha/egg-mac-control/releases/download/v#{version}/EggControl-v#{version}-universal.zip"
  name "EggControl"
  desc "Menu bar battery monitor and configurator for Endgame Gear 4K wireless mice"
  homepage "https://github.com/Strikysha/egg-mac-control"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "EggControl.app"

  uninstall quit: "io.github.strikysha.EggControl"

  caveats <<~EOS
    EggControl is currently ad-hoc signed (not Apple-notarized).
    If macOS blocks the first launch, run:
      xattr -d com.apple.quarantine /Applications/EggControl.app
    Then grant Input Monitoring access in:
      System Settings → Privacy & Security → Input Monitoring → EggControl
  EOS

  zap trash: [
    "~/Library/Application Support/EggControl",
    "~/Library/Caches/io.github.strikysha.EggControl",
    "~/Library/Preferences/io.github.strikysha.EggControl.plist",
    "~/Library/Saved Application State/io.github.strikysha.EggControl.savedState",
  ]
end
