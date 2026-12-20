class Stereoweave < Formula
  desc "Convert MV-HEVC spatial video to side-by-side 3D and inspect EDID"
  homepage "https://github.com/raydeoliveira/stereoweave"
  version "0.2.4"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.4/stereoweave-0.2.4-macos-arm64.tar.gz"
    sha256 "d99942bbb35a8b16c4e7a2caef688f302f52bd2a1674ed929448fbd94fae0cf1"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.4/stereoweave-0.2.4-linux-x86_64.tar.gz"
    sha256 "a4b5102ae104da05bf657cdcd5a0c1bf6ea539b4c689abbf1ca6c24beb1161ef"
  end

  def install
    bin.install "stereoweave"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
    doc.install "examples" if Dir.exist?("examples")
  end

  test do
    assert_match "stereoweave 0.2.4", shell_output("#{bin}/stereoweave --version")
    describe_json = shell_output("#{bin}/stereoweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "XREAL Air/One", shell_output("#{bin}/stereoweave edid inspect --fixture xreal-ar-glasses")
  end
end
