cask "callt" do
  version "1.3.0"
  sha256 "b50ffe2a27f2f16c98f857ad9ca6156127903cd21e16c75d91eb23c749575a21"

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
