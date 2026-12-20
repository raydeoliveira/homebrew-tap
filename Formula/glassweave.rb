class Glassweave < Formula
  desc "Preview lenticular 3D displays and eye tracking via CLI or MCP"
  homepage "https://github.com/raydeoliveira/glassweave"
  version "0.2.4"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.4/glassweave-0.2.4-macos-arm64.tar.gz"
    sha256 "dd93b453d25e6c2c5aef6fb77125b0446e8c462d602ad13860be02daeed9a076"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.4/glassweave-0.2.4-linux-x86_64.tar.gz"
    sha256 "e201cd8491c3dde441db29d21851b15deca2d171002ae091bbb1b027dd4597c9"
  end

  def install
    bin.install "glassweave"
    pkgshare.install "shaders"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
    doc.install "docs" if Dir.exist?("docs")
    doc.install "examples" if Dir.exist?("examples")
  end

  test do
    assert_match "glassweave 0.2.4", shell_output("#{bin}/glassweave --version")
    describe_json = shell_output("#{bin}/glassweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "Odyssey 3D", shell_output("#{bin}/glassweave probe --fixture samsung-odyssey-3d")
  end
end
