cask "nimbra" do
  version "0.1.63"
  sha256 "934f23a1d6635942fd533942ce4622fb9068c4b3abe7e696e6f4feda6f7b4c03"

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
