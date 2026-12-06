cask "axiom" do
  version "1.3.1"
  sha256 "d39b2be5883885bfab2afc3163ed3321c30dfbd21532b5767d0f7a98c24cdf18"

  url "https://github.com/itssuross/axiom/releases/download/v#{version}/Axiom-#{version}-arm64.zip"
  name "Axiom"
  desc "Native macOS IDE written in Swift and Metal"
  homepage "https://github.com/itssuross/axiom"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Axiom.app"
  binary "#{appdir}/Axiom.app/Contents/MacOS/axiom"

  zap trash: [
    "~/.config/axiom",
    "~/Library/Application Support/Axiom",
    "~/Library/Preferences/dev.itssuross.axiom.plist",
    "~/Library/Saved Application State/dev.itssuross.axiom.savedState",
  ]
end
