cask "sleeve" do
  version "4.0.1"
  sha256 "0a7ca64451205465fffe5d278d223c094c0c6fe8dfbacef40753201eab0abb15"

  url "https://github.com/popshia/Sleeve/releases/download/v#{version}/Sleeve-#{version}.dmg"
  name "Sleeve"
  desc "Restore original-language song, album and artist names in Apple Music"
  homepage "https://github.com/popshia/Sleeve"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Sleeve.app"

  zap trash: [
    "~/Library/Application Support/Sleeve",
    "~/Library/Caches/Sleeve",
    "~/Library/Preferences/local.retag.app.plist",
  ]

  caveats <<~EOS
    Sleeve is not notarized. If macOS blocks the first launch, open
    System Settings → Privacy & Security and click Open Anyway.
  EOS
end
