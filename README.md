# Shio Labs' Homebrew tap

Homebrew casks from Shio Labs. For now there's one: [nami](https://namios.dev), the package manager.

## Install nami

```sh
brew trust --cask shiolabs/tap/nami
brew install shiolabs/tap/nami
```

Homebrew loads casks from other taps only once you trust them: the first line does that, for this cask alone.

Homebrew downloads nami's release for your Mac from namios.dev and checks its SHA-256 checksum. The cask's checksums come from the release's SHA256SUMS, whose signature is checked when the cask is made. Then it runs the release's setup as root, so it asks for your password. That puts nami in `/nix` and nami's app, nami.app, in Applications. nami needs macOS 14 (Sonoma) or newer.

Open a new terminal, then try `nami install ripgrep`.

## Updates

nami updates itself once a day. `brew upgrade` leaves it alone.

`brew upgrade --greedy` and `brew reinstall --cask nami` uninstall nami, with every app and tool installed with it, then install it again. Your nami files stay: `nami apply` installs your apps again. To update nami now, run `sudo nami self-update`.

## Uninstall

```sh
brew uninstall --cask nami
```

This runs nami's uninstaller, the one `sudo nami self-uninstall` runs. It removes nami, nami's app, every app and tool installed with nami, and its store in `/nix`. Your nami files (`~/.config/nami`) and your home folder stay.

`brew uninstall --zap --cask nami` also removes `~/.cache/nami`, `~/.local/state/nami` and nami's app settings.

## License

MIT. See [LICENSE](LICENSE).
