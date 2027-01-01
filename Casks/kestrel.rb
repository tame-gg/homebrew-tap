cask "kestrel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.6"
  sha256 arm:   "32a843094f2a1db60df4b62f647beeb651b99e1e8c80fd4c7761151688a91eef",
         intel: "de3e323c82b47d39ff97d11c5cd988968596f9040940c12bbaf2f8d22b1a3b07"

  url "https://cdn.tame.gg/kestrel/#{arch}/#{version}/#{sha256}/Kestrel.zip"
  name "Kestrel"
  desc "System monitor with per-app resource usage and fan controls"
  homepage "https://github.com/tame-gg/Kestrel"

  auto_updates true
  depends_on macos: :monterey

  app "Kestrel.app"

  uninstall quit: "gg.tame.kestrel"
end
