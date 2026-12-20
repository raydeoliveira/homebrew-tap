class Ergctl < Formula
  desc "Read rowing workouts on Concept2 PM5 and FTMS trainers via CLI or MCP"
  homepage "https://github.com/raydeoliveira/ergctl"
  version "0.3.2"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/ergctl/releases/download/v0.3.2/ergctl-0.3.2-macos-arm64.tar.gz"
    sha256 "7fe6c8e7ae0c619a42fce8b846708b9bc798d9275d855a85ea406c6a51a5ba6a"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/ergctl/releases/download/v0.3.2/ergctl-0.3.2-linux-x86_64.tar.gz"
    sha256 "1cd20471b980b576063f1bdafd44469e5d7d1b345e5f5413d5b059c6e4f004f5"
  end

  def install
    bin.install "ergctl"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "ergctl 0.3.2", shell_output("#{bin}/ergctl --version")
    describe_json = shell_output("#{bin}/ergctl --describe")
    assert_match "\"schema_version\":1", describe_json
    probe_json = shell_output("#{bin}/ergctl probe --sim --json")
    assert_match "\"sim-ftms-bike-1\"", probe_json
  end
end
