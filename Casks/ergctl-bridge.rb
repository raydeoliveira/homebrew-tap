cask "ergctl-bridge" do
  version "0.3.2"
  sha256 "d1662cce1fb6e088f2b4445b646d4b3572c149e7ef3c86df26db56d349d8e4a4"

  url "https://github.com/raydeoliveira/ergctl/releases/download/v#{version}/ErgctlBridge-macOS-arm64.zip"
  name "Ergctl Bridge"
  desc "Share Bluetooth trainer and rower readings with a second app"
  homepage "https://github.com/raydeoliveira/ergctl#ergctl-bridge-mac-app"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ErgctlBridge.app"

  zap trash: "~/Library/Preferences/com.raymonddeoliveira.ergctl.bridge.plist"

  caveats <<~EOS
    Apple has not notarized this app, so macOS blocks its first launch.
    Open it once, then choose Open Anyway under System Settings > Privacy & Security.
  EOS
end
