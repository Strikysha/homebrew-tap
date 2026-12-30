cask "eggcontrol" do
  version "1.0.0"
  sha256 "097e9c098573df0ecae85a887a5796d6d068353bf7b76452eb28a1d61e40da40"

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
