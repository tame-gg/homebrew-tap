cask "flavor-desktop" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.1"
  sha256 arm:   "7d025c56be8ac8e99e9c61ade30ce07703f398461dfd15facc189a008e7dddf6",
         intel: "b2c79f6c1792145aa52b45b4ce0c110893fdaf15b7b4520ccf8c52fed23fce68"

  url "https://cdn.tame.gg/flavor-desktop/v1/#{arch}/#{version}/#{sha256}/Flavor.zip"
  auto_updates true
  name "Flavor"
  desc "Desktop app for several Tailscale and Headscale networks side by side"
  homepage "https://github.com/tame-gg/Flavor"

  depends_on formula: "tame-gg/tap/flavor"
  depends_on :macos

  app "Flavor.app"

  caveats <<~EOS
    Flavor.app is not notarized yet, so macOS blocks the first launch.
    Open it once, then click Open Anyway in System Settings > Privacy & Security.
    Or run:
      xattr -dr com.apple.quarantine "#{appdir}/Flavor.app"

    The app needs the daemon running:
      brew services start flavor
  EOS
end
