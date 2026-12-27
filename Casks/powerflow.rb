cask "powerflow" do
  version "2026.52.1"
  sha256 "2240a3672c5773056e95194181c142a9a1471d34d84fd450d34e47daf09c1d8f"

  # Versions are YYYY-WEEK-BUILD: stored dotted so Homebrew can compare them,
  # tagged with hyphens (2026.49.1 -> v2026-49-1).
  url "https://cdn.tame.gg/powerflow/#{version}/#{sha256}/powerflow.zip"
  auto_updates true
  name "Powerflow"
  desc "Menu bar power usage and charging monitor"
  homepage "https://github.com/tame-gg/powerflow"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "powerflow.app", target: "Powerflow.app"

  # Unsigned / non–Developer ID build: clear Gatekeeper quarantine so macOS
  # does not report the app as "damaged" and refuse to open it.
  postflight do
    app_path = "#{appdir}/Powerflow.app"
    system_command "/usr/bin/xattr", args: ["-cr", app_path]
  end

  zap trash: [
    "~/Library/Application Support/Powerflow",
    "~/Library/Caches/Powerflow",
    "~/Library/Logs/Powerflow",
    "~/Library/Preferences/Powerflow.plist",
    "~/Library/WebKit/Powerflow",
  ]

  caveats <<~EOS
    Powerflow is distributed as an unsigned build (no Apple Developer ID /
    notarization). After install, this cask clears Gatekeeper quarantine and
    applies an ad-hoc signature.

    If macOS still says the app is "damaged" and cannot be opened, run:

      xattr -cr "#{appdir}/Powerflow.app"

    Then open Powerflow from Applications (or Spotlight).

    Project: https://github.com/tame-gg/powerflow
    Release: https://github.com/tame-gg/powerflow/releases/tag/v#{version.dots_to_hyphens}
  EOS
end
