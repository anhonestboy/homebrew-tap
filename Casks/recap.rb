cask "recap" do
  version "1.4.1"
  sha256 "48475e6cfd7c68f82c9ec7186a2f23e8df97df47415d0240f127c3030437d49b"

  url "https://github.com/anhonestboy/Recap/releases/download/v#{version}/Recap.dmg"
  name "Recap"
  desc "Live notes for calls: real-time transcription, screenshots and AI notes"
  homepage "https://github.com/anhonestboy/Recap"

  depends_on macos: ">= :tahoe"

  app "Recap.app"

  zap trash: [
    "~/Library/Application Support/Recap",
    "~/Library/Preferences/com.werootbox.recap.plist",
  ]

  caveats <<~EOS
    Recap is not notarized. On first launch, approve it in
    System Settings → Privacy & Security → Open Anyway.
    Requires macOS 26 (Tahoe) or later.
    Recap was previously called CallT: settings are imported on first launch.
  EOS
end
