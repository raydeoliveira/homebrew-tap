class Dutybench < Formula
  desc "Compare firmware power profiling runs from Joulescope CSVs or current summaries"
  homepage "https://github.com/raydeoliveira/dutybench"
  url "https://github.com/raydeoliveira/dutybench/releases/download/v0.1.0/dutybench-0.1.0.zip"
  sha256 "711e95818e2eeb869de7bae57b665b796d0aa7f065af98310b350da4392d3c1c"
  version "0.1.0"
  license :cannot_represent

  depends_on "python@3.12"

  def install
    libexec.install "dutybench.py", "dutybench_core.py", "dutybench_import.py", "dutybench_mcp.py", "examples"
    doc.install "README.md", "LICENSE", "SECURITY.md", "CHANGELOG.md"
    (bin/"dutybench").write <<~EOS
      #!/bin/bash
      exec "#{Formula["python@3.12"].opt_bin}/python3" -B "#{libexec}/dutybench.py" "$@"
    EOS
    (bin/"dutybench-import").write <<~EOS
      #!/bin/bash
      exec "#{Formula["python@3.12"].opt_bin}/python3" -B "#{libexec}/dutybench_import.py" "$@"
    EOS
    chmod 0755, bin/"dutybench"
    chmod 0755, bin/"dutybench-import"
  end

  test do
    describe_json = shell_output("#{bin}/dutybench --describe --json")
    assert_match "\"name\": \"dutybench\"", describe_json
    out = shell_output("#{bin}/dutybench compare #{libexec}/examples/sensor-off.json #{libexec}/examples/sensor-cycle.json --json")
    assert_match "\"status\": \"inconclusive\"", out
  end
end
