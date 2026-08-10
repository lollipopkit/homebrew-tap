# LK's Homebrew Tap

Homebrew tap for [lollipopkit](https://github.com/lollipopkit) projects.

```sh
brew tap lollipopkit/tap
```

## Formulae

### exedev-cli

```sh
brew install lollipopkit/tap/exedev-cli
```

Installs `exedev-ctl` and `exedev-k8s` from the prebuilt release archives of
[exedev-cli](https://github.com/lollipopkit/exedev-cli). macOS and Linux, arm64 and amd64.

## Casks

### mfuse

```sh
brew install --cask lollipopkit/tap/mfuse
```

[MFuse](https://github.com/lollipopkit/mfuse) mounts remote storage in Finder through
File Provider. Requires macOS Sonoma or later.

## Notes

Both projects are below the notability threshold that `brew audit --cask --new` and
homebrew-core enforce, so they live here rather than in the official repositories.

ServerBox is no longer distributed from this tap. It is available from homebrew-cask:

```sh
brew install --cask server-box
```
