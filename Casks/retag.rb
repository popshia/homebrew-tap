cask "retag" do
  version "2.9.0"
  sha256 "a80f50ab7ae12dbf293cd178645d284365b84f46f157986ce5bdde088f86b4ca"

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
