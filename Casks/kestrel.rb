cask "kestrel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.5"
  sha256 arm:   "f698b3697f458a64eeb66895d69672a0cbce84be1941ffee8a263343194398ca",
         intel: "b4f0b40182c73dcf30339463e0952f1a3a02fe029ba21d9fbf6c28fc5bae828b"

  url "https://cdn.tame.gg/kestrel/#{arch}/#{version}/#{sha256}/Kestrel.zip"
  name "Kestrel"
  desc "System monitor with per-app resource usage and fan controls"
  homepage "https://github.com/tame-gg/Kestrel"

  auto_updates true
  depends_on macos: :monterey

  app "Kestrel.app"

  uninstall quit: "gg.tame.kestrel"
end
