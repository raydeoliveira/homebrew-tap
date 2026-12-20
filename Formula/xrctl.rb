class Xrctl < Formula
  desc "Inspect XREAL and Rokid AR glasses, display modes and IMU sensors"
  homepage "https://github.com/raydeoliveira/xrctl"
  version "0.2.2"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/xrctl/releases/download/v0.2.2/xrctl-0.2.2-macos-arm64.tar.gz"
    sha256 "22b07afa2fdc74422b7a771d4bee88329683e1685973a91a6cfaf59f63c29346"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/xrctl/releases/download/v0.2.2/xrctl-0.2.2-linux-x86_64.tar.gz"
    sha256 "6d7d820f5386f8e445c3ca6f3c3ebfcfe7f20aa4a14e8bea46ed0fcaf85fe4bd"
  end

  def install
    bin.install "xrctl"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
    doc.install "docs" if Dir.exist?("docs")
  end

  test do
    assert_match "xrctl 0.2.2", shell_output("#{bin}/xrctl --version")
    describe_json = shell_output("#{bin}/xrctl --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "0x3318", shell_output("#{bin}/xrctl profiles --vendor xreal --json")
    assert_match "XREAL Air", shell_output("#{bin}/xrctl probe --fixture xreal-air --json")
  end
end
