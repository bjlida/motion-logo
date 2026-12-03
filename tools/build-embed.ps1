<#
  build-embed.ps1

  把 motion-logo 仓库里的 SVG 以 base64 内嵌进 svg2png.html 的
  <script id="embedded-data"> 节点。

  为什么需要：预览面板/直接双击打开 HTML 时，页面处在临时路径或 file:// 协议下，
  浏览器不允许 fetch 同目录的 .svg（CORS）。把数据内嵌后，工具页零依赖、
  断网、任意路径都能直接渲染。

  什么时候要重跑：新增/修改了清单里的 SVG 之后。

  用法（在本机终端执行，不是受限沙箱里）：
      powershell -ExecutionPolicy Bypass -File tools\build-embed.ps1
#>

$ErrorActionPreference = 'Stop'

$toolsDir = $PSScriptRoot
$root     = Split-Path -Parent $toolsDir
$htmlPath = Join-Path $toolsDir 'svg2png.html'

if (-not (Test-Path -LiteralPath $htmlPath)) {
    throw "找不到 svg2png.html: $htmlPath"
}

# 与 svg2png.html 里的 MANIFEST 保持一致（相对仓库根）
$manifest = @(
    'assets/readme/hero.svg',
    'assets/readme/hero-zh.svg',
    'assets/readme/method.svg',
    'assets/readme/method-zh.svg',
    'assets/logo-template.svg',
    'examples/gallery/nimbus.svg',
    'examples/gallery/ember.svg',
    'examples/gallery/orbit.svg',
    'examples/gallery/tempo.svg',
    'examples/gallery/byte.svg',
    'examples/gallery/ledger.svg',
    'examples/gallery/sprout.svg',
    'examples/gallery/pulse.svg',
    'examples/gallery/ink.svg',
    'examples/gallery/crumb.svg',
    'examples/knock-english/logos/01-keycap-cat.svg',
    'examples/knock-english/logos/02-typing-parrot.svg',
    'examples/knock-english/logos/03-ghost-keyboard.svg',
    'examples/knock-english/logos/04-robot-abcs.svg',
    'examples/knock-english/logos/05-flame-sprout.svg',
    'examples/knock-english/logos/06-twinkle-star.svg'
)

$map     = [ordered]@{}
$missing = @()

foreach ($rel in $manifest) {
    $p = Join-Path $root ($rel -replace '/', [IO.Path]::DirectorySeparatorChar)
    if (-not (Test-Path -LiteralPath $p)) {
        $missing += $rel
        continue
    }
    $text = Get-Content -LiteralPath $p -Raw -Encoding UTF8
    $b64  = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($text))
    $map[[IO.Path]::GetFileName($rel)] = $b64
}

if ($map.Count -eq 0) {
    throw '一个 SVG 都没读到，检查 $root 是否指向 motion-logo/'
}

# base64 只含 A-Za-z0-9+/=，不会出现引号、反斜杠或 "</script>"，可直接拼进 JSON
$json = ConvertTo-Json -InputObject $map -Compress

$html    = Get-Content -LiteralPath $htmlPath -Raw -Encoding UTF8
$pattern = '(?s)<script id="embedded-data" type="application/json">.*?</script>'

$m = [regex]::Match($html, $pattern)
if (-not $m.Success) {
    throw '在 svg2png.html 里找不到 <script id="embedded-data"> 锚点'
}

$replacement = '<script id="embedded-data" type="application/json">' + $json + '</script>'
$html = $html.Remove($m.Index, $m.Length).Insert($m.Index, $replacement)

# 不加 BOM，避免个别环境把 BOM 当正文渲染
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[IO.File]::WriteAllText($htmlPath, $html, $utf8NoBom)

$kb = [math]::Round((Get-Item -LiteralPath $htmlPath).Length / 1024, 1)
Write-Output ("embedded {0} svg -> {1} KB" -f $map.Count, $kb)

if ($missing.Count -gt 0) {
    Write-Output 'MISSING:'
    $missing | ForEach-Object { Write-Output ("  " + $_) }
}
