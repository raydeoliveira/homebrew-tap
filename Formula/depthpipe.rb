class Depthpipe < Formula
  desc "Render 2D to stereo 3D and convert MV-HEVC spatial video on Metal"
  homepage "https://github.com/raydeoliveira/depthpipe"
  version "0.2.3"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/depthpipe/releases/download/v0.2.3/depthpipe-0.2.3-macos-arm64.tar.gz"
    sha256 "235e432142437abbfe8626edbbb4ae31684bf3a005a19f04fbfaa39b2031882a"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/depthpipe/releases/download/v0.2.3/depthpipe-0.2.3-linux-x86_64.tar.gz"
    sha256 "c8b471f30836f23d07c2a424369edb980f88193acbfe0147a1f08143a5f8d5fc"
  end

  def install
    bin.install "depthpipe"
    pkgshare.install "vulkan-layer" if File.exist?("vulkan-layer")
    pkgshare.install "docs/depth-map-example"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "depthpipe 0.2.3", shell_output("#{bin}/depthpipe --version")
    describe_json = shell_output("#{bin}/depthpipe --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "cyberpunk-2077", shell_output("#{bin}/depthpipe profile --app 1091500 --json")
    assert_match "\"depth_source\":\"input-depth\"", shell_output("#{bin}/depthpipe render --fixture depth-map --dry-run --json")
    assert_match "\"is_mv_hevc\":true", shell_output("#{bin}/depthpipe inspect --fixture spatial --json")
  end
end
