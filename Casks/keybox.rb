cask "keybox" do
  version "0.5.2"
  sha256 "f7ff2e6bf0768ed45dd4ed10879652329982ee9b6ea7d13ac21d1d64c78bd075"

  url "https://github.com/Talljack/keybox-mcp/releases/download/v#{version}/KeyBox-#{version}-macOS.dmg"
  name "KeyBox"
  desc "Local-first vault for passwords, 2FA, cards, and zero-plaintext AI Agent secrets"
  homepage "https://www.talljack.me/keybox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "KeyBox.app"
  binary "#{appdir}/KeyBox.app/Contents/MacOS/kb"

  zap trash: [
    "~/Library/Application Support/KeyBox",
    "~/Library/Preferences/com.yugangcao.keybox.plist",
  ]
end
