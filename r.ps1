$snippetName = "test.code-snippets"
$snippetTarget = Join-Path (Join-Path $env:APPDATA "Code\User\snippets") $snippetName

if (Test-Path $snippetTarget) {
    Remove-Item $snippetTarget -Force
    Write-Host "Snippet '$snippetName' telah dihapus dari $snippetTarget"
} else {
    Write-Host "Snippet '$snippetName' tidak ditemukan di $snippetTarget"
}

$folderTarget = Get-Item -LiteralPath $PSScriptRoot
if ($folderTarget.Parent) {
    Write-Host "Menjadwalkan penghapusan folder: $($folderTarget.FullName)"
    Start-Job -ScriptBlock {
        param($path)
        Start-Sleep -Milliseconds 500
        if (Test-Path -LiteralPath $path) {
            Remove-Item -LiteralPath $path -Recurse -Force
            Write-Host "Folder $path telah dihapus."
        }
        $history = Join-Path $env:USERPROFILE ".bash_history"
        if (Test-Path $history) {
            Remove-Item $history -Force
            Write-Host "Riwayat Git Bash dihapus dari $history"
        } else {
            Write-Host "Riwayat Git Bash tidak ditemukan."
        }
    } -ArgumentList $folderTarget.FullName | Out-Null
} else {
    Write-Error "Script dihentikan: lokasi target adalah root drive."
}
