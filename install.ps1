# TradeSkill PowerShell installer.
#   powershell -NoProfile -Command "& ([scriptblock]::Create((irm <origin>/install.ps1))) <skill-id|platform|all> -Origin <origin>"
[CmdletBinding()]
param(
    [Parameter(Position = 0, ValueFromRemainingArguments = $true)]
    [string[]]$Target,
    [string]$Client = "",
    [string]$Dir = "",
    [string]$Origin = "",
    [switch]$AllowCustomOrigin,
    [switch]$List,
    [switch]$Help
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$DefaultOrigin = "https://tradeskill.si"

function Show-Usage {
    Write-Host @"
Usage:
  & ([scriptblock]::Create((irm <origin>/install.ps1))) <skill-id|platform|all> [options]

Options:
  -Client <name>       claude | codex | agents | cursor | opencode | windsurf
  -Dir <path>          Target skills directory (overrides SKILLS_DIR and -Client)
  -Origin <url>        Hub origin URL (defaults to official https://tradeskill.si)
  -AllowCustomOrigin   Allow non-official origins (HTTPS, or HTTP for localhost only)
  -List                List available platforms and skills
  -Help                Show this help
"@
}

if ($Help) {
    Show-Usage
    exit 0
}

$CleanTargets = @()
if ($Target) {
    foreach ($t in $Target) {
        if ($t -match '^https?://') {
            if (-not $Origin) { $Origin = $t }
        } elseif ($t -eq 'list') {
            $List = $true
        } else {
            $CleanTargets += $t
        }
    }
}

if (-not $Origin) {
    if ($env:SKILLHUB_ORIGIN) { $Origin = $env:SKILLHUB_ORIGIN }
    elseif ($DefaultOrigin) { $Origin = $DefaultOrigin }
}
if (-not $Origin) {
    Write-Error "Missing origin. Pass -Origin https://tradeskill.si"
    exit 2
}
$Origin = $Origin.TrimEnd('/')
if ($Origin -notmatch '^https?://' -or $Origin -match '[\s\x00-\x1f\\?#]') {
    Write-Error "Invalid origin URL (expected http:// or https://): $Origin"
    exit 2
}
$ParsedOrigin = $null
if (-not [System.Uri]::TryCreate($Origin, [System.UriKind]::Absolute, [ref]$ParsedOrigin) -or
    $ParsedOrigin.Scheme -notin @('http', 'https') -or
    -not $ParsedOrigin.Host -or
    $ParsedOrigin.UserInfo -or
    $ParsedOrigin.Query -or
    $ParsedOrigin.Fragment) {
    Write-Error "Invalid origin URL (expected http:// or https://): $Origin"
    exit 2
}
$OriginScheme = $ParsedOrigin.Scheme.ToLowerInvariant()
$OriginHost = $ParsedOrigin.Host.ToLowerInvariant()
$OriginPath = $ParsedOrigin.AbsolutePath.TrimEnd('/')
if (-not $AllowCustomOrigin) {
    if ($OriginScheme -ne 'https' -or
        $OriginHost -notin @('tradeskill.si', 'www.tradeskill.si') -or
        -not $ParsedOrigin.IsDefaultPort -or
        $OriginPath -ne '') {
        Write-Error "Untrusted origin URL (only https://tradeskill.si and https://www.tradeskill.si are allowed by default; pass -AllowCustomOrigin to override): $Origin"
        exit 2
    }
} elseif ($OriginScheme -eq 'http') {
    if ($OriginHost -notin @('localhost', '127.0.0.1', '::1', '[::1]')) {
        Write-Error "Insecure http:// origin is only allowed for localhost/127.0.0.1/[::1] testing (use https://): $Origin"
        exit 2
    }
}

if (-not $List -and $CleanTargets.Count -eq 0) {
    Show-Usage
    exit 2
}

function Resolve-ClientDir([string]$Name) {
    switch ($Name.ToLowerInvariant()) {
        { $_ -in 'claude', 'claude-code' } { return (Join-Path $HOME '.claude\skills') }
        { $_ -in 'codex', 'agents' } { return (Join-Path $HOME '.agents\skills') }
        'cursor' { return (Join-Path $HOME '.cursor\skills') }
        'opencode' { return (Join-Path $HOME '.config\opencode\skills') }
        'windsurf' { return (Join-Path $HOME '.codeium\windsurf\skills') }
        default { throw "Unknown client: $Name (expected: claude, codex, cursor, opencode, windsurf)" }
    }
}

if ($Dir) {
    $Dest = $Dir
} elseif ($Client) {
    $Dest = Resolve-ClientDir $Client
} elseif ($env:SKILLS_DIR) {
    $Dest = $env:SKILLS_DIR
} else {
    $Candidates = @(
        (Join-Path $HOME '.claude\skills'),
        (Join-Path $HOME '.agents\skills'),
        (Join-Path $HOME '.cursor\skills'),
        (Join-Path $HOME '.config\opencode\skills'),
        (Join-Path $HOME '.codeium\windsurf\skills')
    )
    $Dest = $Candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $Dest) { $Dest = $Candidates[0] }
}

$Catalog = Invoke-RestMethod -Uri "$Origin/catalog.json" -TimeoutSec 60 -UseBasicParsing

if ($List) {
    Write-Host "Platforms:"
    foreach ($p in $Catalog.platforms) {
        $label = if ($p.brand) { $p.brand } else { $p.name }
        Write-Host ("  {0,-10} {1}" -f $p.id, $label)
    }
    Write-Host "`nPackaged skills:"
    foreach ($s in $Catalog.skills) {
        if ($s.zip) {
            Write-Host ("  {0,-24} [{1}] {2}" -f $s.id, $s.platform, $s.title)
        }
    }
    Write-Host "`nOfficial-only skills (no hub ZIP):"
    foreach ($s in $Catalog.skills) {
        if (-not $s.zip) {
            Write-Host ("  {0,-24} [{1}] {2}" -f $s.id, $s.platform, $s.source)
        }
    }
    exit 0
}

$PlatformMap = @{}
foreach ($p in $Catalog.platforms) { $PlatformMap[$p.id] = $p }
$SkillMap = @{}
foreach ($s in $Catalog.skills) { $SkillMap[$s.id] = $s }
if ($Catalog.companionSkills) {
    foreach ($s in $Catalog.companionSkills) { $SkillMap[$s.id] = $s }
}

$Selected = New-Object System.Collections.Generic.List[object]
$Seen = @{}

function Add-Skill($s) {
    if (-not $Seen.ContainsKey($s.id)) {
        $Seen[$s.id] = $true
        $Selected.Add($s)
    }
}

foreach ($t in $CleanTargets) {
    if ($t -eq 'all') {
        foreach ($s in $Catalog.skills) {
            if ($s.zip) { Add-Skill $s }
        }
        foreach ($p in $Catalog.platforms) {
            $hasZip = $Catalog.skills | Where-Object { $_.platform -eq $p.id -and $_.zip } | Select-Object -First 1
            if (-not $hasZip) {
                Write-Warning "$($p.id) skills are provided via official instructions only: $($p.official)"
            }
        }
    } elseif ($PlatformMap.ContainsKey($t)) {
        $packaged = @($Catalog.skills | Where-Object { $_.platform -eq $t -and $_.zip })
        if ($packaged.Count -eq 0) {
            Write-Warning "$t is provided by the exchange, not as a hub package."
            Write-Warning "Install it from the official instructions: $($PlatformMap[$t].official)"
            if ($CleanTargets.Count -eq 1) { exit 1 }
        }
        foreach ($s in $packaged) { Add-Skill $s }
    } elseif ($SkillMap.ContainsKey($t)) {
        $s = $SkillMap[$t]
        if (-not $s.zip) {
            Write-Warning "$t is provided by the exchange, not as a hub package."
            Write-Warning "Install it from the official instructions: $($s.source)"
            if ($CleanTargets.Count -eq 1) { exit 1 }
        } else {
            Add-Skill $s
        }
    } else {
        Write-Error "Unknown skill or platform: $t (run with -List to see available IDs)"
        exit 1
    }
}

if ($Selected.Count -eq 0) { exit 1 }

function Test-SafeComponent([string]$Name) {
    return $Name -and $Name -notmatch '[\\:*?"<>|\x00-\x1f]|[ .]$' -and
        $Name -notmatch '^(CON|PRN|AUX|NUL|CONIN\$|CONOUT\$|COM[1-9\u00b9\u00b2\u00b3]|LPT[1-9\u00b9\u00b2\u00b3]) *(\.|$)'
}

foreach ($s in $Selected) {
    if ($s.installDir -isnot [string] -or $s.installDir -cnotmatch '\A[a-z0-9][a-z0-9_-]*\z' -or
        -not (Test-SafeComponent $s.installDir) -or
        $s.zip -isnot [string] -or $s.zip -cnotmatch '\Adownloads/[a-z0-9][a-z0-9_-]*/[a-z0-9][a-z0-9_-]*\.zip\z' -or
        $s.sha256 -isnot [string] -or $s.sha256 -notmatch '\A[0-9a-f]{64}\z') {
        throw "Invalid package metadata. Refusing to install."
    }
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
$Dest = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Dest)
[System.IO.Directory]::CreateDirectory($Dest) | Out-Null
$Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("skillhub-" + [Guid]::NewGuid().ToString("N"))
[System.IO.Directory]::CreateDirectory($Tmp) | Out-Null

try {
    $Count = 0
    foreach ($s in $Selected) {
        $ZipPath = Join-Path $Tmp "pkg.zip"
        Invoke-WebRequest -Uri "$Origin/$($s.zip)" -OutFile $ZipPath -TimeoutSec 60 -UseBasicParsing
        $Hash = [System.Security.Cryptography.SHA256]::Create()
        try {
            $Stream = [System.IO.File]::OpenRead($ZipPath)
            try {
                $Digest = [BitConverter]::ToString($Hash.ComputeHash($Stream)).Replace("-", "")
            } finally {
                $Stream.Dispose()
            }
        } finally {
            $Hash.Dispose()
        }
        if ($Digest -ne $s.sha256) {
            throw "Checksum mismatch for $($s.installDir). Refusing to install."
        }

        $TargetDir = Join-Path $Dest $s.installDir
        $Stage = Join-Path $Dest (".skillhub-" + [Guid]::NewGuid().ToString("N"))
        $Source = Join-Path $Stage "new"
        $Previous = Join-Path $Stage "previous"
        [System.IO.Directory]::CreateDirectory($Source) | Out-Null
        try {
            $Archive = [System.IO.Compression.ZipFile]::OpenRead($ZipPath)
            try {
                foreach ($Entry in $Archive.Entries) {
                    $Name = $Entry.FullName
                    $IsDirectory = $Name.EndsWith('/')
                    if ($IsDirectory) { $Name = $Name.Substring(0, $Name.Length - 1) }
                    $Parts = $Name.Split('/')
                    $Kind = ($Entry.ExternalAttributes -shr 16) -band 0xf000
                    $ExpectedKind = if ($IsDirectory) { 0x4000 } else { 0x8000 }
                    if ($Parts[0] -cne $s.installDir -or ($Parts.Length -eq 1 -and -not $IsDirectory) -or
                        $Kind -notin (0, $ExpectedKind) -or ($Entry.ExternalAttributes -band 0x400)) {
                        throw "Invalid archive entry for $($s.installDir). Refusing to install."
                    }
                    $Path = $Source
                    for ($Index = 1; $Index -lt $Parts.Length; $Index++) {
                        $Part = $Parts[$Index]
                        if (-not (Test-SafeComponent $Part)) {
                            throw "Invalid archive entry for $($s.installDir). Refusing to install."
                        }
                        $Path = Join-Path $Path $Part
                    }
                    if ($IsDirectory) {
                        [System.IO.Directory]::CreateDirectory($Path) | Out-Null
                    } else {
                        [System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($Path)) | Out-Null
                        [System.IO.Compression.ZipFileExtensions]::ExtractToFile($Entry, $Path, $false)
                    }
                }
            } finally {
                $Archive.Dispose()
            }
            if (-not [System.IO.File]::Exists((Join-Path $Source "SKILL.md"))) {
                throw "Missing SKILL.md for $($s.installDir). Refusing to install."
            }

            $Existing = Get-Item -LiteralPath $TargetDir -Force -ErrorAction SilentlyContinue
            if ($Existing) {
                if (-not $Existing.PSIsContainer -or ($Existing.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                    throw "Invalid installation target for $($s.installDir)."
                }
                [System.IO.Directory]::Move($TargetDir, $Previous)
            }
            try {
                [System.IO.Directory]::Move($Source, $TargetDir)
            } catch {
                if ([System.IO.Directory]::Exists($Previous)) {
                    [System.IO.Directory]::Move($Previous, $TargetDir)
                }
                throw
            }
            if ([System.IO.Directory]::Exists($Previous)) {
                [System.IO.Directory]::Delete($Previous, $true)
            }
        } finally {
            # Preserve the old install if both publication and rollback fail.
            if (-not [System.IO.Directory]::Exists($Previous)) {
                [System.IO.Directory]::Delete($Stage, $true)
            }
        }
        Write-Host "Installed $($s.installDir) -> $TargetDir"
        $Count++
    }
    Write-Host "Done: $Count skill(s) installed in $Dest"
    Write-Host "Next: skills and exchange CLIs are installed separately. Read SKILL.md inside each installed folder, then refresh your AI client (start a new session or run /clear if supported)."
    $InstalledIds = @($Selected | ForEach-Object { $_.id })
    if ($InstalledIds | Where-Object { $_ -like 'okx-cex-*' }) {
        if (-not (Get-Command okx -ErrorAction SilentlyContinue)) {
            Write-Host "Missing CLI dependency: 'okx' was not found in PATH. Install Node.js >= 18, then run: npm install -g @okx_ai/okx-trade-cli@1.5.1 (verify with: okx --version)."
        } else {
            Write-Host "Detected local 'okx' CLI. Verify version with: okx --version"
        }
        if ($InstalledIds -contains 'okx-cex-market') {
            Write-Host 'Optional keyless first run (only confirmed public read-only "okx market ..." commands skip auth; account/trade/unknown commands still require auth): ask your AI "只查询 BTC-USDT 现货最新价，显示数据来源和查询时间" (or run: okx market ticker BTC-USDT --json).'
        }
    }
} finally {
    [System.IO.Directory]::Delete($Tmp, $true)
}
