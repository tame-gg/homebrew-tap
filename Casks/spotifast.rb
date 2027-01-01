cask "spotifast" do
  version "0.19.0"
  sha256 "ce988872791b1c31632434a72b48db3f1320e6554e9567f6a62a10a0f4ec4c7f"

  url "https://github.com/tame-gg/homebrew-tap/releases/download/spotifast-#{version}/Spotifast-universal.zip"
  name "Spotifast"
  desc "Native Spotify client with the tame.gg marketplace, themes and synced lyrics"
  homepage "https://github.com/tame-gg/spotifast"

  depends_on :macos

  app "Spotifast.app"
  binary "#{appdir}/Spotifast.app/Contents/MacOS/Spotifast", target: "spotifast"

  caveats <<~EOS
    This tame.gg build is ad-hoc signed and has not been notarized by Apple.
    If macOS blocks first launch, review it in System Settings > Privacy & Security.
    Update this build with brew upgrade --cask tame-gg/tap/spotifast.
  EOS
end
