# FarShelf for Windows installer (PowerShell)
# Usage: irm https://farshelf.hayworth.dev/install.ps1 | iex
#
# Downloads the latest signed Windows release (win-v*) from coshe/farshelf,
# verifies its SHA-256 checksum, installs it per-user, and prints next steps.

$ErrorActionPreference = "Stop"

$Repo = "coshe/farshelf"
$AssetName = "blobmount.exe"
$ShaAssetName = "blobmount.exe.sha256"

if ($PSVersionTable.PSVersion.Major -lt 6) {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
}

Write-Host "Checking latest FarShelf Windows release..." -ForegroundColor Cyan
$Headers = @{
    "User-Agent" = "FarShelf-Installer"
    "Accept"     = "application/vnd.github+json"
}

$Releases = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases?per_page=30" -Headers $Headers
$Release = $Releases |
    Where-Object { -not $_.draft -and -not $_.prerelease -and $_.tag_name -like "win-v*" } |
    Select-Object -First 1

if (-not $Release) {
    throw "No published Windows release (win-v*) was found on https://github.com/$Repo/releases."
}

$ExeAsset = $Release.assets | Where-Object { $_.name -eq $AssetName } | Select-Object -First 1
$ShaAsset = $Release.assets | Where-Object { $_.name -eq $ShaAssetName } | Select-Object -First 1

if (-not $ExeAsset -or -not $ShaAsset) {
    throw "Release $($Release.tag_name) is missing $AssetName or $ShaAssetName."
}

$TempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("farshelf-install-" + [Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $TempDir -Force | Out-Null

try {
    $ExePath = Join-Path $TempDir $AssetName
    $ShaPath = Join-Path $TempDir $ShaAssetName

    Write-Host "Downloading FarShelf $($Release.tag_name)..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $ExeAsset.browser_download_url -OutFile $ExePath -Headers $Headers
    Invoke-WebRequest -Uri $ShaAsset.browser_download_url -OutFile $ShaPath -Headers $Headers

    $ExpectedHash = ((Get-Content -Path $ShaPath -Raw).Trim() -split '\s+')[0].ToLowerInvariant()
    $ActualHash = (Get-FileHash -Path $ExePath -Algorithm SHA256).Hash.ToLowerInvariant()

    if ($ExpectedHash -notmatch '^[0-9a-f]{64}$') {
        throw "Invalid SHA-256 file contents for $($Release.tag_name)."
    }
    if ($ActualHash -ne $ExpectedHash) {
        throw "SHA-256 verification failed!`n  Expected: $ExpectedHash`n  Actual:   $ActualHash"
    }

    Write-Host "SHA-256 verified ($ActualHash)." -ForegroundColor Green
    Write-Host "Installing FarShelf..." -ForegroundColor Cyan

    & $ExePath install
    if ($LASTEXITCODE -ne 0) {
        throw "FarShelf installer exited with code $LASTEXITCODE."
    }

    Write-Host ""
    Write-Host "FarShelf $($Release.tag_name) is installed." -ForegroundColor Green
    Write-Host "Run 'blobmount settings' (or launch FarShelf from the Start Menu) to add a connection."
} finally {
    Remove-Item -Path $TempDir -Recurse -Force -ErrorAction SilentlyContinue
}
