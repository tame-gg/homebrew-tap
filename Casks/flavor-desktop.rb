cask "flavor-desktop" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.3"
  sha256 arm:   "169090dd282c4dffa6c94c6bb3d01f0e8d40417e56c2e36ed1467db3318d63ea",
         intel: "50e9c04045f662b5ed1cacf91d9f9b169766feb3278cc683e9f5deea811682c0"

  url "https://cdn.tame.gg/flavor-desktop/v1/#{arch}/#{version}/#{sha256}/Flavor.zip"
  name "Flavor"
  desc "Desktop app for several Tailscale and Headscale networks side by side"
  homepage "https://github.com/tame-gg/Flavor"

  auto_updates true
  depends_on formula: "tame-gg/tap/flavor"
  depends_on macos: :monterey

  app "Flavor.app"

  uninstall quit: "dev.lunarlabs.flavor"

  caveats <<~EOS
    The app needs the daemon running:
      brew services start flavor
  EOS
end
