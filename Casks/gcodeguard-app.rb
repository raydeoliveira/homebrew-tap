cask "gcodeguard-app" do
  version "0.1.2"
  sha256 "f855568464a97db5eb55bf857f7e456f530bee55706f989a9efa4513c20f228b"

  url "https://github.com/raydeoliveira/gcodeguard/releases/download/v0.1.1/Gcodeguard-macOS-arm64.zip"
  name "GCodeGuard"
  desc "Check G-code files against several 3D printers before printing"
  homepage "https://github.com/raydeoliveira/gcodeguard#gcodeguard-for-mac"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Gcodeguard.app"

  zap trash: "~/Library/Preferences/com.raymonddeoliveira.gcodeguard.plist"

  caveats <<~EOS
    Apple has not notarized this app, so macOS blocks its first launch.
    Open it once, then choose Open Anyway under System Settings > Privacy & Security.
  EOS
end
