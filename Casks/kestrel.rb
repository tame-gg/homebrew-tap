cask "kestrel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.8"
  sha256 arm:   "9ebea3d80e7b1d57df12f9bf8985f05248ad85293143d6ef3e3ef29ba544effa",
         intel: "3b4f0d82dfdca74bbce3e369fd272e64e520220ea8ed657bab103c2ed31b298c"

  url "https://cdn.tame.gg/kestrel/#{arch}/#{version}/#{sha256}/Kestrel.zip"
  name "Kestrel"
  desc "System monitor with per-app resource usage and fan controls"
  homepage "https://github.com/tame-gg/Kestrel"

  auto_updates true
  depends_on macos: :monterey

  app "Kestrel.app"

  uninstall quit: "gg.tame.kestrel"
end
