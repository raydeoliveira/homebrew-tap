cask "depthpipe-cinema" do
  version "0.3.0"
  sha256 "073387068bbc7c1b1cb7baa722441c7ffa8c17114fc3d88d4e8717a6fb530a05"

  url "https://github.com/raydeoliveira/depthpipe/releases/download/v#{version}/DepthPipe-Cinema-#{version}-macos-arm64.zip"
  name "DepthPipe Cinema"
  desc "Convert 2D movies to 3D offline"
  homepage "https://github.com/raydeoliveira/depthpipe#depthpipe-cinema-mac-app"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DepthPipe Cinema.app"

  zap trash: [
    "~/Library/Caches/com.raymonddeoliveira.depthpipe.cinema",
    "~/Library/Preferences/com.raymonddeoliveira.depthpipe.cinema.plist",
  ]

  caveats <<~EOS
    Apple has not notarized this app, so macOS blocks its first launch.
    Open it once, then choose Open Anyway under System Settings > Privacy & Security.
  EOS
end
