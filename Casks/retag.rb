cask "retag" do
  version "3.3.2"
  sha256 "58d2bd0f82b47ca2a98a722a121597344e9a7966cf094d605286d2d73227b0c0"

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
