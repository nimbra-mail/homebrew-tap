cask "nimbra" do
  version "0.1.83"
  sha256 "c5bf878f71939291514e93b6972d29060ce8a539c6cffb6e57a1d6830f38928c"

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
