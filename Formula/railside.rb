class Railside < Formula
  desc "Side notch for macOS: dev servers, ports, processes, temperatures and health"
  homepage "https://github.com/anhonestboy/railside"
  url "https://github.com/anhonestboy/railside/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "a91153a9be4110a549935ba77622ba0d2874bc2604e6523fbd28ff8e4b99975d"
  license "MIT"
  head "https://github.com/anhonestboy/railside.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/anhonestboy/homebrew-tap/releases/download/railside-0.2.1"
    sha256 arm64_sequoia: "b4131cf04ed480607695f61cd0f04a0366cd8a490a96489f622d576d595f8b02"
  end

  # Xcode is only needed to build from source: bottles (macOS 15+, Apple Silicon) install without it.
  # The Command Line Tools for macOS 27 lack the SwiftUI macro plugin, so full Xcode is required.
  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  def install
    ENV["VERSION"] = version.to_s
    ENV["BUILD"] = "1"
    ENV["NO_ZIP"] = "1"
    ENV["SWIFTPM_FLAGS"] = "--disable-sandbox"
    # Homebrew installs update with `brew upgrade`: build without the Sparkle updater.
    ENV["RAILSIDE_NO_SPARKLE"] = "1"
    system "scripts/build-app.sh"

    prefix.install "dist/Railside.app"
    bin.install_symlink prefix/"Railside.app/Contents/Helpers/railside"
  end

  service do
    run [opt_prefix/"Railside.app/Contents/MacOS/Railside"]
    keep_alive false
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start Railside now and at every login:
        brew services start railside

      Or open it once:
        open #{opt_prefix}/Railside.app

      To find it in Spotlight/Launchpad, link it into ~/Applications:
        ln -sf #{opt_prefix}/Railside.app ~/Applications/Railside.app

      Toggle the panel with ⌥⌘N. CLI: `railside ls`, `railside ports`, `railside health`.
    EOS
  end

  test do
    assert_match "Health:", shell_output("#{bin}/railside health")
    assert_match "PORT", shell_output("#{bin}/railside ports")
  end
end
