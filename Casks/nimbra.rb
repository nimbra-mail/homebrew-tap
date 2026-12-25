cask "nimbra" do
  version "0.1.86"
  sha256 "0f1b71e98970be24348ba53d41fe638cd964f2b27cc58a242e596d247ba9fca4"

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
