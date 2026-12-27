# FarShelf

Native cloud storage drives for **Windows**, **macOS**, **Android**, and **iOS** — mount Azure Blob Storage, Amazon S3, Cloudflare R2, Backblaze B2, Google Cloud Storage, Wasabi, and MinIO directly in your file manager.

This repository hosts **signed public releases**, the Windows installer script (`install.ps1`), and **community issue tracking / discussions**. No source code is stored here.

- Website: <https://farshelf.hayworth.dev>
- Homebrew Tap: <https://github.com/coshe/homebrew-farshelf>
- Issues: <https://github.com/coshe/farshelf/issues>

---

## Install

### macOS (signed & notarized universal `.dmg`)

**Homebrew (recommended, via [`coshe/homebrew-farshelf`](https://github.com/coshe/homebrew-farshelf)):**

```bash
brew install --cask coshe/farshelf/farshelf
```

**Manual download:**

Download the latest `FarShelf-<version>-universal.dmg` and `.sha256` checksum from [Releases](https://github.com/coshe/farshelf/releases?q=macos-v).

Verify the checksum before opening:

```bash
shasum -a 256 -c FarShelf-<version>-universal.dmg.sha256
```

Requires macOS 14 (Sonoma) or newer. Universal binary (`arm64` + `x86_64`).

### Windows (`x64`, Authenticode-signed)

**PowerShell:**

```powershell
irm https://raw.githubusercontent.com/coshe/farshelf/main/install.ps1 | iex
```

**Manual download:**

Download the latest `FarShelf-<version>-x64.exe` and `.sha256` checksum from [Releases](https://github.com/coshe/farshelf/releases?q=win-v).

**WinGet (once published):**

```powershell
winget install Hayworth.FarShelf
```

### Android & iOS

See <https://farshelf.hayworth.dev> for Google Play and App Store / TestFlight availability.

---

## Verifying Releases

Every release asset includes a matching `.sha256` file:

- **macOS / Linux:** `shasum -a 256 -c <file>.sha256`
- **Windows (PowerShell):** `(Get-FileHash <file> -Algorithm SHA256).Hash`
