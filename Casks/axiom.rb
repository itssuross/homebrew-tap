cask "axiom" do
  version "1.5.0"
  sha256 "a640b3bd1c0467773ffe300c14e221aa62c2d0019b9369e693e4e43295439408"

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
