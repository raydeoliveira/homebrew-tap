class Edidsmith < Formula
  desc "Parse monitor EDID, CTA-861 and DisplayID and check HDMI bandwidth"
  homepage "https://github.com/raydeoliveira/edidsmith"
  version "0.2.3"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/edidsmith/releases/download/v0.2.3/edidsmith-0.2.3-macos-arm64.tar.gz"
    sha256 "e85d3e777f57d1e9a12df80090f1dca0b5efc45c3fcbedaa740cc5fe21e61cae"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/edidsmith/releases/download/v0.2.3/edidsmith-0.2.3-linux-x86_64.tar.gz"
    sha256 "f10170a9eeedf7f6bf971c53cbe3ae8a8b2cd3f0a39f88353f66e2bc8c9898b9"
  end

  def install
    bin.install "edidsmith"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "edidsmith 0.2.3", shell_output("#{bin}/edidsmith --version")
    describe_json = shell_output("#{bin}/edidsmith --describe")
    assert_match "\"schema_version\":1", describe_json
    # The built-in fixture stores 12 name characters, so the 13-character name prints as "XREAL Air/On".
    assert_match "XREAL Air/On (NRL 3a4c:0574)", shell_output("#{bin}/edidsmith edid inspect --fixture xreal-ar-glasses")
  end
end
