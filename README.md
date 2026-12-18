# Optanik Homebrew tap

Install the [Optanik](https://optanik.com) desktop apps on a Mac with [Homebrew](https://brew.sh). Every app is signed with Optanik LLC's Apple Developer ID and notarized by Apple, and keeps itself up to date.

```sh
brew install --cask optanik/tap/optanik            # Optanik: RMM, remote desktop and patching
brew install --cask optanik/tap/optanik-keyring    # Optanik Keyring: team password manager
brew install --cask optanik/tap/optanik-ticketing  # Optanik Ticketing: help desk
brew install --cask optanik/tap/optameet           # OptaMeet: video meetings with AI notes
```

| Cask | App | What it is |
|---|---|---|
| `optanik` | Optanik.app | RMM and remote desktop for Windows, Linux and macOS computers |
| `optanik-keyring` | Optanik Keyring.app | Team password manager with BitLocker keys and TOTP |
| `optanik-ticketing` | Optanik Ticketing.app | Help desk and ticketing for IT teams and MSPs |
| `optameet` | OptaMeet.app | Video meetings with recording, captions and AI transcripts |

Requires macOS 13 Ventura or later, on Apple silicon or Intel.

Uninstall with `brew uninstall --cask <name>`, or add `--zap` to also remove the app's settings.

## Other platforms

- **Windows:** download from [optanik.com/download](https://optanik.com/download) (winget listing in review).
- **Linux:** `curl -fsSL https://optanik.com/install/linux | sh`

## New to Optanik?

Free for homelabs and personal use up to 30 computers, and free on one machine for a business: [create an account](https://app.optanik.com/login?mode=register&type=personal) or try the [live demo](https://demo.optanik.com).
