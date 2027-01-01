# tame-gg Homebrew tap

Homebrew formulae and casks for [tame-gg](https://github.com/tame-gg) apps.

## Tap

```bash
brew tap tame-gg/tap
```

Homebrew maps the GitHub repo [`tame-gg/homebrew-tap`](https://github.com/tame-gg/homebrew-tap) to the tap name **`tame-gg/tap`**.

On Homebrew 6+, third-party taps must be trusted before casks will load:

```bash
brew trust tame-gg/tap
```


## Install Kestrel

[Kestrel](https://github.com/tame-gg/Kestrel) monitors system resources and controls fans on supported Macs. Homebrew selects the signed, notarized build for Apple silicon or Intel. Requires macOS Monterey or later.

```bash
brew install --cask tame-gg/tap/kestrel
```

On macOS 13 or later, choose **Fans → Set up fan control** and approve Kestrel in System Settings to enable manual fan controls. Monitoring works without this permission.

## Install Spotifast

[Spotifast](https://github.com/tame-gg/spotifast) is a native Spotify client for Apple Silicon and Intel Macs. The tame.gg build includes the [marketplace](https://github.com/tame-gg/spotifast/blob/main/MARKETPLACE.md), Spicy Glow and Silk lyrics, and Spicetify palette imports.

```bash
brew tap tame-gg/tap
brew trust --cask tame-gg/tap/spotifast
brew install --cask tame-gg/tap/spotifast
```

The cask installs `Spotifast.app` and the `spotifast` command. If you already have another build of Spotifast, the two use the same application name and settings. Spotify Premium is required for playback.

The app is ad-hoc signed and has not been notarized by Apple. If macOS blocks first launch, [review the app in Privacy & Security](https://support.apple.com/guide/mac-help/mh40616/mac).

```bash
brew upgrade --cask tame-gg/tap/spotifast
brew uninstall --cask tame-gg/tap/spotifast
```

## Install FreshLock

[FreshLock](https://github.com/tame-gg/freshlock) protects any macOS app with Touch ID, Apple Watch, or your Mac password.

```bash
brew tap tame-gg/tap
brew trust tame-gg/tap   # Homebrew 6+
brew install --cask freshlock
```

Or:

```bash
brew install --cask tame-gg/tap/freshlock
```

### Accessibility

FreshLock needs Accessibility permission for its lock overlay. Grant it in
**System Settings → Privacy & Security → Accessibility**.

### Gatekeeper / “damaged” app

Release builds may be **unsigned** (no Apple Developer ID / notarization). The
cask’s `postflight` clears quarantine with `xattr -cr` and applies an ad-hoc
`codesign`. If macOS still says the app is damaged:

```bash
xattr -cr /Applications/FreshLock.app
open /Applications/FreshLock.app
```

### Upgrade / uninstall

```bash
brew upgrade --cask freshlock
brew uninstall --cask freshlock
```

### Links

- App repo: https://github.com/tame-gg/freshlock
- Releases: https://github.com/tame-gg/freshlock/releases

## Install Powerflow

[Powerflow](https://github.com/tame-gg/powerflow) is a menu-bar Mac power / charging monitor (fork with macOS 27 fixes).

```bash
brew tap tame-gg/tap
brew trust tame-gg/tap   # Homebrew 6+
brew install --cask powerflow
```

Or in one shot after tapping and trusting:

```bash
brew install --cask tame-gg/tap/powerflow
```

Apple Silicon (arm64) only for the current release asset.

### Gatekeeper / “damaged” app

Release builds are **not** signed with an Apple Developer ID and are **not** notarized. On first open, macOS Gatekeeper may quarantine the download and show:

> “Powerflow.app” is damaged and can’t be opened.

The cask’s `postflight` clears quarantine with `xattr -cr` and applies an ad-hoc `codesign`. That is usually enough.

If you still hit the warning, clear quarantine manually:

```bash
xattr -cr /Applications/Powerflow.app
open /Applications/Powerflow.app
```

### Upgrade / uninstall

```bash
brew upgrade --cask powerflow
brew uninstall --cask powerflow
```

### Links

- App repo: https://github.com/tame-gg/powerflow
- Releases: https://github.com/tame-gg/powerflow/releases
- Latest cask target: [v0.2.3-macos27](https://github.com/tame-gg/powerflow/releases/tag/v0.2.3-macos27)

## Install Flavor

[Flavor](https://github.com/tame-gg/Flavor) runs several Tailscale and Headscale networks side by side. The formula installs the daemon (`flavord`) and CLI (`flavorctl`); the cask installs the desktop app.

```bash
brew tap tame-gg/tap
brew trust tame-gg/tap   # Homebrew 6+
brew install flavor
brew services start flavor
brew install --cask flavor-desktop
```

Intel and Apple Silicon. System-wide names are Linux-only; see the [macOS guide](https://github.com/tame-gg/Flavor/wiki/macOS).

### Gatekeeper

Flavor.app is ad-hoc signed, not notarized, so macOS blocks the first launch. Open it once, then click **Open Anyway** in **System Settings → Privacy & Security**. Or:

```bash
xattr -dr com.apple.quarantine /Applications/Flavor.app
```

### Upgrade / uninstall

```bash
brew upgrade flavor flavor-desktop
brew services stop flavor
brew uninstall --cask flavor-desktop
brew uninstall flavor
```

Uninstalling keeps your networks in `~/Library/Application Support/flavor`.

### Links

- App repo: https://github.com/tame-gg/Flavor
- Releases: https://github.com/tame-gg/Flavor/releases

## License

Cask definitions in this tap are provided for convenience. Application licenses remain with their respective projects.
