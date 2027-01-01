cask "spotifast" do
  version "0.19.0,2"
  sha256 "f84e2b9762e5645cee828e4c52f8969cf693719df55d6a15816c17f88345a0fc"

  url "https://github.com/tame-gg/homebrew-tap/releases/download/spotifast-#{version.csv.first}-#{version.csv.second}/Spotifast-universal.zip"
  name "Spotifast"
  desc "Native Spotify client with the tame.gg marketplace, themes and synced lyrics"
  homepage "https://github.com/tame-gg/spotifast"

  depends_on :macos

  app "Spotifast.app"
  binary "#{appdir}/Spotifast.app/Contents/MacOS/Spotifast", target: "spotifast"
end
