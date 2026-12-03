<#
.SYNOPSIS
    Validate motion-logo SVG output. Auto-checks everything a script can check;
    the visual-only rules (blush inside silhouette, 32px legibility) stay manual.

.EXAMPLE
    .\validate-svg.ps1 -Dir ..\examples\knock-english\logos
    .\validate-svg.ps1 -Dir ..\examples\gallery -MaxKB 8
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Dir,
    [int]$MaxKB = 6,
    [int]$MaxAnimated = 2,
    [int]$MaxStops = 2,
    [switch]$Quiet
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $Dir)) {
    Write-Host "Directory not found: $Dir" -ForegroundColor Red
    exit 2
}

$files = Get-ChildItem -LiteralPath $Dir -Filter *.svg -File
if (-not $files) {
    Write-Host "No .svg files in: $Dir" -ForegroundColor Yellow
    exit 2
}

$rows = @()
$failCount = 0

foreach ($f in $files) {
    $problems = @()
    $text = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
    $sizeKB = [Math]::Round($f.Length / 1KB, 1)

    # ---- 1. well-formed XML -------------------------------------------------
    $xmlOk = $false
    try {
        [xml]$doc = $text
        $xmlOk = $true
    } catch {
        $problems += 'XML_BAD'
        $doc = $null
    }

    # ---- 2. viewBox --------------------------------------------------------
    # Skip structural checks when the XML is broken: reporting "viewBox=" and
    # "squircle(none)" alongside XML_BAD is just noise, the file needs fixing first.
    $viewBox = ''
    if ($xmlOk) {
        $viewBox = $doc.DocumentElement.GetAttribute('viewBox')
        if ($viewBox -ne '0 0 100 100') {
            $problems += "viewBox=$viewBox"
        }

        # ---- 3. squircle radius -------------------------------------------
        # accept any single rx in 18..30 on a rect that spans roughly the safe area
        $rxOk = $false
        $rxNote = 'none'
        foreach ($m in [regex]::Matches($text, '<rect\b[^>]*\brx="([\d.]+)"[^>]*>')) {
            $rx = [double]$m.Groups[1].Value
            if ($rx -ge 18 -and $rx -le 30) { $rxOk = $true; $rxNote = "rx=$rx"; break }
        }
        if (-not $rxOk) { $problems += "squircle($rxNote)" }
    }

    # ---- 4. reduced motion -------------------------------------------------
    if ($text -notmatch 'prefers-reduced-motion') {
        $problems += 'no-reduced-motion'
    }

    # ---- 5. animated element count ----------------------------------------
    # count animation declarations that are not "none", ignoring the
    # prefers-reduced-motion block where animation:none is expected
    $styleBlocks = [regex]::Matches($text, '(?s)<style[^>]*>(.*?)</style>')
    $animCount = 0
    foreach ($sb in $styleBlocks) {
        $css = $sb.Groups[1].Value
        foreach ($a in [regex]::Matches($css, '(?i)(?<![\w-])animation\s*:\s*([^;}]+)')) {
            $val = $a.Groups[1].Value.Trim()
            if ($val -match '^(none|initial|inherit|unset)\b') { continue }
            $animCount++
        }
    }
    if ($animCount -eq 0) {
        $problems += 'no-animation'
    } elseif ($animCount -gt $MaxAnimated) {
        $problems += "anim=$animCount>max"
    }

    # ---- 6. gradient stops -------------------------------------------------
    $badGrad = @()
    foreach ($g in [regex]::Matches($text, '(?s)<linearGradient[^>]*>(.*?)</linearGradient>')) {
        $stops = ([regex]::Matches($g.Groups[1].Value, '<stop\b')).Count
        if ($stops -gt $MaxStops) { $badGrad += "$stops stops" }
    }
    foreach ($g in $badGrad) { $problems += "grad($g)" }

    # ---- 7. size + title ---------------------------------------------------
    if ($sizeKB -gt $MaxKB) { $problems += "size=${sizeKB}KB>${MaxKB}KB" }
    if ($text -notmatch '<title[^>]*>\s*\S') { $problems += 'no-title' }

    # ---- 8. duplicate ids inside the file ---------------------------------
    $ids = @{}
    $dup = @()
    foreach ($m in [regex]::Matches($text, '\bid="([^"]+)"')) {
        $v = $m.Groups[1].Value
        if ($ids.ContainsKey($v)) { $dup += $v } else { $ids[$v] = 1 }
    }
    if ($dup.Count -gt 0) { $problems += ('dup-id:' + (($dup | Select-Object -Unique) -join ',')) }

    $status = if ($problems.Count -eq 0) { 'PASS' } else { 'FAIL' }
    if ($problems.Count -gt 0) { $failCount++ }

    $rows += [pscustomobject]@{
        File     = $f.Name
        Status   = $status
        KB       = $sizeKB
        Anims    = $animCount
        Problems = ($problems -join ' | ')
    }
}

# ---- report ---------------------------------------------------------------
# Two output hardening choices, both learned the hard way:
#  - hand-aligned columns instead of Format-Table, because Out-String can inject
#    control characters that render as stray glyphs
#  - colours only when attached to a real console, because ANSI reset sequences
#    leak as visible characters when output is piped or captured
$useColor = -not [Console]::IsOutputRedirected

function Write-Line {
    param([string]$Text, [string]$Color)
    if ($useColor -and $Color) {
        Write-Host $Text -ForegroundColor $Color
    } else {
        Write-Host $Text
    }
}

if (-not $Quiet) {
    Write-Line ("{0,-28} {1,-6} {2,6} {3,5}  {4}" -f 'FILE', 'STATUS', 'KB', 'ANIM', 'PROBLEMS') $null
    Write-Line ('-' * 78) $null
    foreach ($r in $rows) {
        $color = if ($r.Status -eq 'PASS') { 'Green' } else { 'Red' }
        Write-Line ("{0,-28} {1,-6} {2,6} {3,5}  {4}" -f $r.File, $r.Status, $r.KB, $r.Anims, $r.Problems) $color
    }
    Write-Line '' $null
}

$pass = $files.Count - $failCount
Write-Line '' $null
Write-Line ("{0}/{1} passed, {2} failed  (dir: {3})" -f $pass, $files.Count, $failCount, $Dir) `
    $(if ($failCount -eq 0) { 'Green' } else { 'Red' })

if ($failCount -eq 0) {
    Write-Line '' $null
    Write-Line 'Still manual (a script cannot judge these):' 'Cyan'
    Write-Line '  - blush / highlights inside the silhouette, not floating on the gradient' $null
    Write-Line '  - legible silhouette and eyes at 32px' $null
    Write-Line '  - the set actually reads as one family (radius, spacing, lightness)' $null
    Write-Line '  - no artwork or palette left over from the reference case' $null
}

exit $(if ($failCount -eq 0) { 0 } else { 1 })
