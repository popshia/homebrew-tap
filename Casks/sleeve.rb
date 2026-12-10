cask "sleeve" do
  version "3.4"
  sha256 "2630c93e2c5f857dc32db5431f67c7a668824a6920129fa7f10cf2a070d6252d"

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
