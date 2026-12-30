cask "eggcontrol" do
  version "1.0.0"
  sha256 "77c483d08311b5b71041fcd42f6aed77889f4560f7a5b2c3d144c03f29204eb6"

  url "https://github.com/Strikysha/egg-mac-control/releases/download/v#{version}/EggControl-v#{version}-universal.zip"
  name "EggControl"
  desc "Menu bar battery monitor and configurator for Endgame Gear 4K wireless mice"
  homepage "https://github.com/Strikysha/egg-mac-control"

  depends_on macos: ">= :sonoma"

  app "EggControl.app"

  caveats <<~EOS
    EggControl is currently ad-hoc signed (not Apple-notarized).
    If macOS blocks the first launch, run:
      xattr -cr /Applications/EggControl.app
    Then grant Input Monitoring access in:
      System Settings → Privacy & Security → Input Monitoring → EggControl
  EOS

  zap trash: [
    "~/Library/Application Support/EggControl",
    "~/Library/Preferences/io.github.strikysha.EggControl.plist",
  ]
end
