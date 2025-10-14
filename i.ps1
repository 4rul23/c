$snippetName = "test.code-snippets"
$source = Join-Path $PSScriptRoot $snippetName
if (-not (Test-Path $source)) {
    Write-Error "Snippet file '$source' tidak ditemukan."
    exit 1
}

$targetDir = Join-Path $env:APPDATA "Code\User\snippets"
if (-not (Test-Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir | Out-Null
}

$target = Join-Path $targetDir $snippetName
Copy-Item -Path $source -Destination $target -Force

Write-Host "Snippet '$snippetName' telah dipasang ke $target"
