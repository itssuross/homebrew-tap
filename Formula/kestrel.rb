class Kestrel < Formula
  desc "Native Apple Silicon ARM64 hypervisor and bare-metal kernel runner"
  homepage "https://github.com/itssuross/kestrel"
  url "https://github.com/itssuross/kestrel/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "fdaa872b0fb1371ec7db9ddfce4e1666e03b641a88240e30626a579327a94b8d"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox",
                  "--config-path", buildpath/".swiftpm-configuration",
                  "--security-path", buildpath/".swiftpm-security"
    bin.install ".build/release/kestrel"
    system "codesign", "--entitlements", "Kestrel.entitlements", "--force", "-s", "-", bin/"kestrel"
  end

  test do
    assert_match "kestrel 1.0.0", shell_output("#{bin}/kestrel --version")
    assert_match "kestrel", shell_output("#{bin}/kestrel --help")
    entitlements = shell_output("codesign -d --entitlements - #{bin}/kestrel 2>&1")
    assert_match "com.apple.security.hypervisor", entitlements
  end
end
