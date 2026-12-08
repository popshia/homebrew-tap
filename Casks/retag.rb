cask "retag" do
  version "3.1"
  sha256 "84eb8f1dca02260aadc66d7c262876c61feb0abb30401a265cf77dc638ff769b"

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
