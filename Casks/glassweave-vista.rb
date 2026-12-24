cask "glassweave-vista" do
  version "0.1.0"
  sha256 "fcfbabf1750727968dc2c219a0d2166ec2b5d87552480a90bbeb4124d0be4065"

  url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.4/GlassWeave-Vista-#{version}-macos-arm64.zip"
  name "GlassWeave Vista"
  desc "Turn a photo into a live wallpaper with depth"
  homepage "https://github.com/raydeoliveira/glassweave#glassweave-vista-mac-app"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "GlassWeave Vista.app"

  zap trash: "~/Library/Preferences/com.raymonddeoliveira.glassweave.vista.plist"

  caveats <<~EOS
    Apple has not notarized this app, so macOS blocks its first launch.
    Open it once, then choose Open Anyway under System Settings > Privacy & Security.
  EOS
end
