<div align="center">
  <h1>homebrew-tap</h1>
  <p><strong>Talljack 官方 Homebrew 软件源，提供 Apple 官方签名公证的原生 macOS 应用与命令行工具。</strong></p>

  <p>
    <a href="./README.md">English</a> · <a href="./README_zh.md">简体中文</a> · <a href="https://www.talljack.me">个人网站</a> · <a href="https://github.com/Talljack/keybox-mcp">KeyBox MCP 与技能库</a>
  </p>

  <p>
    <img src="https://img.shields.io/badge/macOS-14%2B%20Universal-111827?style=flat-square" alt="macOS 14+" />
    <img src="https://img.shields.io/badge/Apple-Notarized-2563EB?style=flat-square" alt="Apple Notarized" />
    <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-10B981?style=flat-square" alt="MIT License" /></a>
  </p>
</div>

## 一键安装

一行命令同时安装 `/Applications/KeyBox.app` 并将 `kb` 命令行链接进系统 `PATH`：

```bash
brew install --cask talljack/tap/keybox
```

安装完成后，一键探测并接入本机 AI 编码工具（Claude Code、Cursor、Codex CLI、Windsurf、Antigravity）：

```bash
kb setup
npx skills add Talljack/keybox-mcp
```

## 已收录软件清单

| Cask 名称 | 当前版本 | 功能简介 | 相关链接 |
| :--- | :--- | :--- | :--- |
| [`keybox`](./Casks/keybox.rb) | `0.5.2` | 本地优先的密码、2FA 验证器、银行卡与 AI Agent 零明文密钥保险库（含 `KeyBox.app` + `kb` CLI） | [文档与发布页](https://github.com/Talljack/keybox-mcp) · [产品官网](https://www.talljack.me/keybox) |

## 更新与卸载

升级到最新公证版本：

```bash
brew update
brew upgrade --cask talljack/tap/keybox
```

卸载应用本体与 `kb` 命令软链（除非显式加 `--zap`，否则不会触碰你的本地加密保险库数据）：

```bash
brew uninstall --cask keybox
```

## 安全与签名校验

本软件源中的所有安装包均经 **Apple Developer ID 签名与 Apple 官方公证**（原生支持 Apple Silicon 与 Intel 双架构），并在 [`Casks/keybox.rb`](./Casks/keybox.rb) 中锁定完整 `SHA-256` 校验值。

## 开源协议

本仓库中的 Homebrew Cask 配方文件采用 [MIT License](./LICENSE) 开源。
