cask "xrctl-head-tracker" do
  version "0.2.4"
  sha256 "a3761a7f8a791b7011ca7180e67081e5e47271379249ac4664417dd295ffda6c"

  url "https://github.com/raydeoliveira/xrctl/releases/download/v0.2.3/xrctl-Head-Tracker-#{version}-macos-arm64.zip"
  name "xrctl Head Tracker"
  desc "Head tracking for X-Plane and OpenTrack with a camera or AR glasses"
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
