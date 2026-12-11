class Railside < Formula
  desc "Side notch for macOS: dev servers, ports, processes, temperatures and health"
  homepage "https://github.com/anhonestboy/railside"
  url "https://github.com/anhonestboy/railside/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "8bee8cab3b56d0866c8c85dcd5dde289a88d151cb9ffb63f9bba74ce28b90d24"
  license "MIT"
  head "https://github.com/anhonestboy/railside.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/anhonestboy/homebrew-tap/releases/download/railside-0.4.2"
    sha256 arm64_sequoia: "6d596c80da288a329cd0606f823be89fb499aa8303d3fa042ea60f0b69f2be08"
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
