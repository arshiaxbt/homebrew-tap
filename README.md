# Wireseal Homebrew Tap

Official Homebrew tap for the [Wireseal](https://wireseal.dev) CLI (`@wireseal/cli`) and offline Ed25519 receipt / C2SP Merkle transparency verifier (`wireseal-verify`).

## Install

```bash
brew tap arshiaxbt/tap
brew install wireseal
brew install wireseal-verify
```

Both formulae can be installed side by side without binary conflicts.

## Quickstart

```bash
wireseal --version
wireseal init --client claude-code
wireseal-verify --version
wireseal-verify log-verify --api https://api.wireseal.dev
```
