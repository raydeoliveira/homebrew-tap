cask "stereoweave-viewer" do
  version "0.1.0"
  sha256 "dbe8fff0a8addfdec7d9437b81af4f7b516d9dd59505d907ad2e33a10d41dfd4"

  url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.4/StereoWeaveViewer-#{version}-macos-arm64.zip"
  name "StereoWeave Viewer"
  desc "Show an enlarged live copy of one window"
  homepage "https://github.com/raydeoliveira/stereoweave#stereoweave-viewer-mac-app"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "StereoWeave Viewer.app"

  zap trash: "~/Library/Preferences/com.raymonddeoliveira.stereoweave.viewer.plist"

  caveats <<~EOS
    Apple has not notarized this app, so macOS blocks its first launch.
    Open it once, then choose Open Anyway under System Settings > Privacy & Security.
  EOS
end
