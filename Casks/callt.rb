cask "callt" do
  version "1.3.1"
  sha256 "8c2df1bef1e46c70cfbe9ef8a0d1a57afdc80a5529a6a1c8426286d98eb1d200"

  url "https://github.com/anhonestboy/CallT/releases/download/v#{version}/CallT.dmg"
  name "CallT"
  desc "Record, transcribe and summarize calls on-device"
  homepage "https://github.com/anhonestboy/CallT"

  app "CallT.app"

  caveats <<~EOS
    CallT is not notarized. On first launch, approve it in
    System Settings → Privacy & Security → Open Anyway.
    Requires macOS 26 (Tahoe) or later.
  EOS
end
