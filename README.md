# FarShelf

Native cloud storage drives for **Windows**, **macOS**, **Android**, and **iOS** — mount Azure Blob Storage, Amazon S3, Cloudflare R2, Backblaze B2, Google Cloud Storage, Wasabi, and MinIO directly in your file manager.

This repository hosts **public releases**, the **Homebrew tap**, and **community issue tracking / discussions**. No source code is stored here.

- Website: <https://farshelf.hayworth.dev>
- Issues: <https://github.com/coshe/farshelf/issues>

---

## Install

### macOS (signed & notarized universal `.dmg`)

**Homebrew (recommended):**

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

### Windows (`x64`)

> Public signed Windows builds (`win-v*`) will appear here once code signing is enabled.

**PowerShell:**

```powershell
irm https://farshelf.hayworth.dev/install.ps1 | iex
```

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
