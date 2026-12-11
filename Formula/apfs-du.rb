class ApfsDu < Formula
  desc "Read-only APFS disk usage analyzer: bytes that come back when a path is deleted"
  homepage "https://github.com/alexsorokoletov/apfs-du"
  url "https://github.com/alexsorokoletov/apfs-du/releases/download/v0.1.0/apfs-du-v0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "e84fb2c6531b8f7ccca345f58cda2016be470a844d49bda3572da34a6c5ec1cc"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "apfs-du"
    pkgshare.install "SKILL.md"
  end

  test do
    assert_match "apfs-du #{version}", shell_output("#{bin}/apfs-du --version")
    (testpath/"d/sub").mkpath
    (testpath/"d/sub/a.bin").write "x" * 2_000_000
    out = JSON.parse(shell_output("#{bin}/apfs-du scan #{testpath}/d --json --threads 1 --background"))
    assert_equal 2_000_000, out["root"]["logical"]
    assert_equal 1, out["root"]["files"]
  end
end
