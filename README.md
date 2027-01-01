# Homebrew Tap for Köprü

[![Test cask](https://github.com/Irfanwani/homebrew-kopru/actions/workflows/test.yml/badge.svg)](https://github.com/Irfanwani/homebrew-kopru/actions/workflows/test.yml)
[![Update cask](https://github.com/Irfanwani/homebrew-kopru/actions/workflows/update-cask.yml/badge.svg)](https://github.com/Irfanwani/homebrew-kopru/actions/workflows/update-cask.yml)

[Live English ⇄ Türkçe / Bahasa Indonesia call translator for macOS.](https://github.com/Irfanwani/kopru)

## Install

```sh
brew install --cask irfanwani/kopru/kopru
```

This installs **Köprü.app** into `/Applications`. Köprü requires macOS 26 or later on Apple
silicon.

## Updates

The cask is normally updated automatically from the latest [Köprü release](https://github.com/Irfanwani/kopru/releases). The updater runs hourly, can be dispatched instantly by the release workflow, and audits + installs the updated cask before committing. `brew upgrade --cask kopru` installs the new version once it is available.

Maintainers can also run the **Update cask** workflow manually from the Actions tab. See the [release guide](https://github.com/Irfanwani/kopru/blob/main/RELEASING.md) for the optional `TAP_TOKEN` setup.

## Upgrade

```sh
brew upgrade --cask kopru
```

Köprü is ad-hoc signed rather than notarized. macOS may ask you to approve it on
first launch, and updates may require allowing Microphone access for Köprü again
because the signature changes with each build.

## Uninstall

```sh
brew uninstall --cask kopru
```

## Links

- [Köprü source](https://github.com/Irfanwani/kopru)
- [Releases](https://github.com/Irfanwani/kopru/releases)
- [Issues](https://github.com/Irfanwani/kopru/issues)

Licensed under the [MIT License](https://github.com/Irfanwani/kopru/blob/main/LICENSE).
