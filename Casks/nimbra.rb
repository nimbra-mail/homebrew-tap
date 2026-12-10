cask "nimbra" do
  version "0.1.51"
  sha256 "c92d36511075ea4bd5327b7fe1d8ac233c3e2f9e8e11b49600da475940e06bd7"

  url "https://github.com/nimbra-mail/desktop/releases/download/v#{version}/Nimbra-#{version}.dmg",
      verified: "github.com/nimbra-mail/desktop/"
  name "Nimbra"
  desc "Calm, fast email client"
  homepage "https://nimbra.me/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Nimbra.app"

  zap trash: [
    "~/Library/Application Support/Nimbra",
    "~/Library/Caches/Nimbra",
    "~/Library/Preferences/com.riangle.nimbra.plist",
    "~/Library/Saved Application State/com.riangle.nimbra.savedState",
  ]
end
