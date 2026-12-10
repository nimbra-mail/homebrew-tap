<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/icon-dark.png" />
    <img src=".github/assets/icon-light.png" alt="Nimbra" width="128" height="128" />
  </picture>

  <h1>Nimbra for Homebrew</h1>

  <p><strong>One command, and Nimbra is on your Mac.</strong></p>

  <p>
    The Homebrew tap for <a href="https://github.com/nimbra-mail/desktop">Nimbra for Mac</a>, the calm, fast email client.<br />
    It installs the same signed and notarized app as <a href="https://nimbra.me/download">nimbra.me/download</a>, straight from its GitHub release.
  </p>

  <p>
    <img src="https://img.shields.io/badge/Homebrew-cask-fbb040?style=flat&logo=homebrew&logoColor=white" alt="Homebrew cask" />
    <img src="https://img.shields.io/badge/macOS-13%2B-black?style=flat&logo=apple" alt="macOS 13 or newer" />
    <img src="https://img.shields.io/badge/Apple%20silicon-arm64-555?style=flat" alt="Apple silicon" />
    <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-3da639?style=flat" alt="MIT license" /></a>
    <a href="https://nimbra.me/discord"><img src="https://img.shields.io/badge/chat-Discord-5865F2?style=flat&logo=discord&logoColor=white" alt="Discord" /></a>
  </p>

  <p>
    <a href="#install">Install</a> ·
    <a href="#updates">Updates</a> ·
    <a href="#uninstall">Uninstall</a> ·
    <a href="#how-the-cask-is-kept-current">How it's kept current</a> ·
    <a href="https://nimbra.me/discord">Discord</a>
  </p>
</div>

## Install

```sh
brew trust --cask nimbra-mail/tap/nimbra
brew install --cask nimbra-mail/tap/nimbra
```

Homebrew 7 and later load casks from taps other than its own only once you trust them, which the first line does
for Nimbra's cask alone. The second adds the tap, checks the download against its checksum, and puts `Nimbra.app`
in your Applications folder. On an older Homebrew, the second line is all you need.

Nimbra needs a Mac with Apple silicon and macOS 13 Ventura or later.

## Updates

Nimbra updates itself, as it does when installed from the website: it checks for a new version and installs it
when you're ready. The cask says so (`auto_updates true`), so `brew upgrade` leaves it to the app. To have Homebrew
install the latest version anyway:

```sh
brew upgrade --cask --greedy nimbra
```

## Uninstall

```sh
brew uninstall --cask nimbra
```

That removes the app and keeps your settings and the mail Nimbra keeps on this Mac. To remove those too:

```sh
brew uninstall --zap --cask nimbra
```

This deletes `~/Library/Application Support/Nimbra` (the encrypted mail store and settings), `~/Library/Caches/Nimbra`
and Nimbra's preferences. Your mail stays with your provider. The sign-ins Nimbra kept in the Keychain are not
touched; remove them in Keychain Access if you want them gone too.

## How the cask is kept current

[`Casks/nimbra.rb`](Casks/nimbra.rb) points at the notarized disk image of a
[desktop release](https://github.com/nimbra-mail/desktop/releases), with its SHA-256. Each release of the app
updates the version and checksum here, so the tap always installs the newest Nimbra. Pre-releases are left out.

Questions or problems: open an issue on [nimbra-mail/desktop](https://github.com/nimbra-mail/desktop/issues), or
come say hi on [Discord](https://nimbra.me/discord).
