cask "retag" do
  version "3.4"
  sha256 "0bedbedeef9e136b825a8881fdef221f896e09ac7845aaabdae1f63baf06f49c"

  url "https://github.com/popshia/ReTag/releases/download/v#{version}/ReTag-#{version}.dmg"
  name "ReTag"
  desc "Restore original-language song, album and artist names in Apple Music"
  homepage "https://github.com/popshia/ReTag"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "ReTag.app"

  zap trash: [
    "~/Library/Application Support/Retag",
    "~/Library/Caches/Retag",
    "~/Library/Preferences/local.retag.app.plist",
  ]

  caveats <<~EOS
    ReTag is not notarized. If macOS blocks the first launch, open
    System Settings → Privacy & Security and click Open Anyway.
  EOS
end
