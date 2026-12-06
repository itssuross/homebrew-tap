cask "axiom" do
  version "1.4.0"
  sha256 "f74987fcf48181ecd6bd6dda19c5f1661aca8533952d5f26342c3f12144b8b85"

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
