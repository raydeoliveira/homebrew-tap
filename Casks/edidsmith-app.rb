cask "edidsmith-app" do
  version "0.2.3"
  sha256 "7622d7c8cb0a97077fc30af66dad2112bd449944a7a421081dcca42eaa12caa8"

  url "https://github.com/raydeoliveira/edidsmith/releases/download/v#{version}/EdidSmith-macOS-arm64.zip"
  name "EdidSmith"
  desc "Read a display's EDID and check a signal against the cable"
  homepage "https://github.com/raydeoliveira/edidsmith#edidsmith-for-mac"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "EdidSmith.app"

  zap trash: "~/Library/Preferences/com.raymonddeoliveira.edidsmith.plist"

  caveats <<~EOS
    Apple has not notarized this app, so macOS blocks its first launch.
    Open it once, then choose Open Anyway under System Settings > Privacy & Security.
  EOS
end
