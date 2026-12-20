class Luxdmx < Formula
  desc "Control DMX lighting over Art-Net 4 and sACN via CLI or MCP"
  homepage "https://github.com/raydeoliveira/luxdmx"
  version "0.2.3"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/luxdmx/releases/download/v0.2.3/luxdmx-0.2.3-macos-arm64.tar.gz"
    sha256 "222332ce0d70f29b0fce1453006f49de75f9c44bffba1f0235e4ab31082851de"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/luxdmx/releases/download/v0.2.3/luxdmx-0.2.3-linux-x86_64.tar.gz"
    sha256 "8793d492c91b63fec225f6a53cfbc52623e4bf128146a99df1e9299406423b03"
  end

  def install
    bin.install "luxdmx"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "luxdmx 0.2.3", shell_output("#{bin}/luxdmx --version")
    describe_json = shell_output("#{bin}/luxdmx --describe")
    assert_match "\"schema_version\":1", describe_json
    solve_json = shell_output("#{bin}/luxdmx solve --gel L201 --dim 80 --fixture aputure-600c-rgbww --json")
    assert_match "\"L201\"", solve_json
  end
end
