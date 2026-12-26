cask "keybox" do
  version "0.6.0"
  sha256 "19b148443ab7d3769e2d86ac345430c7178a3006d74fb6e9c20093d8c38a46e3"

  url "https://github.com/Talljack/keybox-mcp/releases/download/v#{version}/KeyBox-#{version}-macOS.dmg"
  name "KeyBox"
  desc "Local-first vault for passwords, 2FA, cards, and zero-plaintext AI Agent secrets"
  homepage "https://www.talljack.me/keybox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "KeyBox.app"
  binary "#{appdir}/KeyBox.app/Contents/MacOS/kb"

  zap trash: [
    "~/Library/Application Support/KeyBox",
    "~/Library/Preferences/com.yugangcao.keybox.plist",
  ]
end
