cask "nimbra" do
  version "0.1.77"
  sha256 "73d014a8cd19583bfe78c2e0a514f55e6680e2cd9fd7c1029f3c805959220654"

  url "https://github.com/nimbra-mail/desktop/releases/download/v#{version}/Nimbra-#{version}.dmg"
  name "Nimbra"
  desc "Calm, fast email client"
  homepage "https://nimbra.me/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Nimbra.app"

  zap trash: [
    "~/Library/Application Support/Nimbra",
    "~/Library/Caches/Nimbra",
    "~/Library/Preferences/com.riangle.nimbra.plist",
    "~/Library/Saved Application State/com.riangle.nimbra.savedState",
  ]
end
