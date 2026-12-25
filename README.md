<div align="center">
  <h1>homebrew-tap</h1>
  <p><strong>Official Homebrew Tap for native macOS apps and developer tools built by Talljack.</strong></p>

  <p>
    <a href="./README.md">English</a> · <a href="./README_zh.md">简体中文</a> · <a href="https://www.talljack.me">Website</a> · <a href="https://github.com/Talljack/keybox-mcp">KeyBox MCP &amp; Skill</a>
  </p>

  <p>
    <img src="https://img.shields.io/badge/macOS-14%2B%20Universal-111827?style=flat-square" alt="macOS 14+" />
    <img src="https://img.shields.io/badge/Apple-Notarized-2563EB?style=flat-square" alt="Apple Notarized" />
    <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-10B981?style=flat-square" alt="MIT License" /></a>
  </p>
</div>

## Quick Install

Install `KeyBox.app` and link the `kb` CLI into your `PATH` in one command:

```bash
brew install --cask talljack/tap/keybox
```

Then wire your installed AI coding agents (Claude Code, Cursor, Codex CLI, Windsurf, Antigravity) to KeyBox's zero-plaintext MCP server:

```bash
kb setup
npx skills add Talljack/keybox-mcp
```

## Available Casks

| Cask | Version | Description | Links |
| :--- | :--- | :--- | :--- |
| [`keybox`](./Casks/keybox.rb) | `0.5.2` | Local-first macOS vault for passwords, 2FA TOTP, bank cards, and zero-plaintext AI Agent secrets (`KeyBox.app` + `kb` CLI) | [Docs & Releases](https://github.com/Talljack/keybox-mcp) · [Website](https://www.talljack.me/keybox) |

## Updating & Uninstalling

Upgrade to the latest notarized release:

```bash
brew update
brew upgrade --cask talljack/tap/keybox
```

Uninstall the app bundle and `kb` symlink (leaves your encrypted vault untouched unless `--zap` is passed):

```bash
brew uninstall --cask keybox
```

## Security & Verification

Every Cask in this tap points to an **Apple Developer ID signed and Apple-notarized** Universal binary (`arm64` + `x86_64`) pinned by its exact `SHA-256` digest in [`Casks/keybox.rb`](./Casks/keybox.rb).

## License

Formulae in this repository are licensed under the [MIT License](./LICENSE).
