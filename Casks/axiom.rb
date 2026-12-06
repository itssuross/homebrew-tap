cask "axiom" do
  version "1.3.2"
  sha256 "e9ff6e90c11be693795a8b13778be7c092d0f6c7324f8e6690611daf5f604cbf"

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
