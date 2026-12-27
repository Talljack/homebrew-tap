cask "keybox" do
  version "0.7.0"
  sha256 "a7773dc0cecc375e32c65003bf84c502c550c446417172ff3a22cd33c14e78d5"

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
