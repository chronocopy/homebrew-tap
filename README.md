# chronocopy Homebrew tap

[chronocopy](https://github.com/chronocopy/app) backs up chosen folders to a NAS share with dated
snapshots, and restores any file as it was. It needs a Mac with Apple Silicon.

```bash
brew install chronocopy/tap/chronocopy
```

To get a newer version later:

```bash
brew update && brew upgrade chronocopy
```

`Formula/chronocopy.rb` is written by the release workflow of `chronocopy/app`, so a change made here
is lost at the next release. Change
[`scripts/brew-formula.sh`](https://github.com/chronocopy/app/blob/main/scripts/brew-formula.sh)
instead.
