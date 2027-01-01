cask "kestrel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.7"
  sha256 arm:   "54e1ecb1c8f948f841e6a9d70b84f02aba50a090959ba3157eabb4df4d73e613",
         intel: "5bc71f7908501f22ae14188dfba3551eb9db5568660f65aa7a6a179654517d0e"

  url "https://cdn.tame.gg/kestrel/#{arch}/#{version}/#{sha256}/Kestrel.zip"
  name "Kestrel"
  desc "System monitor with per-app resource usage and fan controls"
  homepage "https://github.com/tame-gg/Kestrel"

  auto_updates true
  depends_on macos: :monterey

  app "Kestrel.app"

  uninstall quit: "gg.tame.kestrel"
end
