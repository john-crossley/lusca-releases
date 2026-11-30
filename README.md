# Lusca

Lusca is a native Git client for repositories with lots of images, including snapshots stored in Git LFS. Compare images side by side, with a swipe, as an onion skin, or by highlighting changed pixels. Review text changes with syntax-highlighted diffs, stage individual lines, and browse file history.

## Install on macOS

Lusca requires an Apple Silicon Mac running macOS 15 Sequoia or later.

### Homebrew

```sh
brew tap john-crossley/lusca https://github.com/john-crossley/lusca-releases.git
brew install --cask john-crossley/lusca/lusca
```

The tap and the ZIP are public. To update, run `brew update` and
`brew upgrade --cask john-crossley/lusca/lusca`.

If you already use the old private tap, switch its remote. The reset below replaces the
local tap checkout, so save any local edits to the tap first.

```sh
brew tap --custom-remote john-crossley/lusca https://github.com/john-crossley/lusca-releases.git
brew update-reset "$(brew --repository john-crossley/lusca)"
```

### Manual download

1. Open the [latest release](https://github.com/john-crossley/lusca-releases/releases/latest) and download the `Lusca-<version>-arm64.zip` asset.
2. Unzip it and drag `Lusca.app` to **Applications**.
3. Open Lusca and choose **Open Repository…** (⌘O) to select a local Git repository.

The app is signed and notarized. To update, quit Lusca and replace the app in **Applications** with the new version. Your settings are stored separately.

## Using Lusca

- Open **Review** to see uncommitted changes or compare your branch with a base branch such as `origin/develop`.
- Sort images by how much they changed, step through earlier versions, or mark files as reviewed as you go.
- Press ⌘K to open the command palette, or press **?** for keyboard shortcuts.
- From a terminal, run `/Applications/Lusca.app/Contents/MacOS/lusca .` in a Git repository. Add `--base origin/develop` to review your branch against that base.

Read the [user guide](docs/guide.md) for details on image review, Git LFS, staging, and recovery.

Lusca is proprietary software, free to use, including at work. See the [licence](LICENSE).
