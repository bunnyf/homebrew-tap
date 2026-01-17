# Homebrew Tap for bunnyf

This repository contains Homebrew formulae for my projects.

## Installation

```bash
brew tap bunnyf/tap
```

## Available Formulae

### cfshare

Share local files via Cloudflare Tunnel with one command.

```bash
brew install bunnyf/tap/cfshare
```

Or:

```bash
brew tap bunnyf/tap
brew install cfshare
```

## Usage

After installation:

```bash
# Share a file
cfshare ~/Documents/report.pdf

# Share a directory publicly
cfshare ~/Pictures --public

# Check status
cfshare

# Stop sharing
cfshare stop
```

For more information, visit [cfshare on GitHub](https://github.com/bunnyf/cfshare).
