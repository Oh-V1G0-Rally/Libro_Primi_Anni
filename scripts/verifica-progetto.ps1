$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$missing = @()

Get-ChildItem -LiteralPath $root -Recurse -Filter '*.tex' | ForEach-Object {
    $file = $_
    $content = Get-Content -LiteralPath $file.FullName -Raw
    [regex]::Matches($content, '\\(?:input|include)\{([^}]+)\}') | ForEach-Object {
        $target = Join-Path $root ($_.Groups[1].Value + '.tex')
        if (-not (Test-Path -LiteralPath $target)) {
            $missing += "$($file.Name): $target"
        }
    }
}

$cover = Join-Path $root 'assets\copertina-percorso.png'
if (-not (Test-Path -LiteralPath $cover)) {
    $missing += "Copertina mancante: $cover"
}

if ($missing.Count -gt 0) {
    Write-Error ("Riferimenti mancanti:`n" + ($missing -join "`n"))
}

$chapterCount = (Get-ChildItem -LiteralPath (Join-Path $root 'capitoli') -Filter '*.tex').Count
$placeholderCount = (Get-ChildItem -LiteralPath $root -Recurse -Filter '*.tex' |
    Select-String -Pattern '\\segnaposto\{' -AllMatches |
    ForEach-Object { $_.Matches.Count } |
    Measure-Object -Sum).Sum

Write-Output "Verifica superata."
Write-Output "File di capitolo: $chapterCount"
Write-Output "Segnaposto ancora da personalizzare: $placeholderCount"
Write-Output "Documento radice: $(Join-Path $root 'main.tex')"
