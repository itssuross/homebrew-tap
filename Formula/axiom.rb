class Axiom < Formula
  desc "Native code editor for Apple Silicon Macs"
  homepage "https://github.com/itssuross/axiom"
  url "https://github.com/itssuross/axiom/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "d4dd03eb4f09d67bb9d8028ef1df8f521af167ca130572e7cbb5dfccc6fec681"
  license "MIT"
  head "https://github.com/itssuross/axiom.git", branch: "main"

  depends_on xcode: ["27.0", :build]
  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    inreplace "scripts/bundle.sh", "swift build -c release",
              "swift build -c release --disable-sandbox --config-path .swiftpm-configuration " \
              "--security-path .swiftpm-security"
    system "./scripts/bundle.sh"
    prefix.install "build/Axiom.app"
    bin.install_symlink prefix/"Axiom.app/Contents/MacOS/Axiom" => "axiom"
  end

  def caveats
    <<~EOS
      To open Axiom.app from the terminal, run:
        open "#{opt_prefix}/Axiom.app"
    EOS
  end

  test do
    assert_match "Axiom 1.3.0", shell_output("#{bin}/axiom --version")
  end
end
