cask "xrctl-head-tracker" do
  version "0.2.3"
  sha256 "2a9e0c688c83be363150139235c6b1093cc2a14de4405a35946e5c62a06c1980"

  url "https://github.com/raydeoliveira/xrctl/releases/download/v#{version}/xrctl-Head-Tracker-#{version}-macos-arm64.zip"
  name "xrctl Head Tracker"
  desc "Send head angles from a camera or AR glasses to OpenTrack"
  homepage "https://github.com/raydeoliveira/xrctl#xrctl-head-tracker-mac-app"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "xrctl Head Tracker.app"

  zap trash: "~/Library/Preferences/com.raymonddeoliveira.xrctl.headtracker.plist"

  caveats <<~EOS
    Apple has not notarized this app, so macOS blocks its first launch.
    Open it once, then choose Open Anyway under System Settings > Privacy & Security.
  EOS
end
