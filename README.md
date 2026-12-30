# homebrew-tap

Personal Homebrew tap for `kb-digest` and CLI tools.

## Prerequisites

Requires macOS or Linux with Homebrew installed.

## Install `kb-digest`

```bash
brew tap xingyu-shi/tap https://github.com/xingyu-shi/homebrew-tap.git
brew install xingyu-shi/tap/kb-digest
kb-digest --version
```

## Upgrade

```bash
brew update && brew upgrade xingyu-shi/tap/kb-digest
```

## Uninstall

```bash
brew uninstall xingyu-shi/tap/kb-digest
brew untap xingyu-shi/tap
```

## First-Time Setup / Migration

```bash
# First-time setup
kb-digest setup

# Migrating from a local checkout
kb-digest install
kb-digest agents install <agent> --force
```
