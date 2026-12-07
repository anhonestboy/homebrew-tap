class Railside < Formula
  desc "Side notch for macOS: dev servers, ports, processes, temperatures and health"
  homepage "https://github.com/anhonestboy/railside"
  url "https://github.com/anhonestboy/railside/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f6b538a2363a09f8aa40db4a7a096addd5a32ebb5578fcb54578fe1389b3a980"
  license "MIT"
  head "https://github.com/anhonestboy/railside.git", branch: "main"

  # Xcode is only needed to build from source: bottles (macOS 15+) install without it.
  # The Command Line Tools for macOS 27 lack the SwiftUI macro plugin, so full Xcode is required.
  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  def install
    ENV["VERSION"] = version.to_s
    ENV["BUILD"] = "1"
    ENV["NO_ZIP"] = "1"
    ENV["SWIFTPM_FLAGS"] = "--disable-sandbox"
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
