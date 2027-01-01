cask "kestrel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.10"
  sha256 arm:   "c8bb2cd47ae86352e6d282d7f9158505c952d6b109436355138df88a3426eeeb",
         intel: "823ef1e46d3681bda9643dfe78ceb443364d15405dacf89444a49b96eafd9e94"

  url "https://cdn.tame.gg/kestrel/#{arch}/#{version}/#{sha256}/Kestrel.zip"
  name "Kestrel"
  desc "System monitor with per-app resource usage and fan controls"
  homepage "https://github.com/tame-gg/Kestrel"

  auto_updates true
  depends_on macos: :monterey

  app "Kestrel.app"

  uninstall quit: "gg.tame.kestrel"
end
