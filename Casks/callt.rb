cask "callt" do
  version "1.3.2"
  sha256 "1ceee9f1739993b3e44c8e9ecd9b72124b3d07c512319f46d3c9b121d3ad5d7f"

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
