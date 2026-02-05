# Сборка XPI для Firefox (пути в архиве с / для совместимости)
# Запуск: из папки FF_NotebookLM выполнить: .\build-xpi.ps1

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = $PSScriptRoot
$dest = Join-Path (Split-Path $root -Parent) "add-to-notebooklm.xpi"

$include = @(
    'manifest.json',
    'background.js',
    'background.html',
    'popup',
    'content',
    'app',
    'lib',
    'icons',
    '_locales',
    'LICENSE',
    'README.md'
)

if (Test-Path $dest) { Remove-Item $dest -Force }

$zipPath = [System.IO.Path]::ChangeExtension($dest, '.zip')
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

[System.IO.Compression.ZipFile]::Open($zipPath, 'Create') | ForEach-Object {
    $zip = $_
    try {
        foreach ($item in $include) {
            $src = Join-Path $root $item
            if (-not (Test-Path $src)) { continue }
            if (Test-Path $src -PathType Container) {
                Get-ChildItem -Path $src -Recurse -File | ForEach-Object {
                    $rel = $_.FullName.Substring($root.Length + 1).Replace('\', '/')
                    $entry = $zip.CreateEntry($rel, [System.IO.Compression.CompressionLevel]::Optimal)
                    $entryStream = $entry.Open()
                    try {
                        $fileStream = [System.IO.File]::OpenRead($_.FullName)
                        $fileStream.CopyTo($entryStream)
                    } finally {
                        $fileStream.Dispose()
                        $entryStream.Close()
                    }
                }
            } else {
                $rel = $item.Replace('\', '/')
                $entry = $zip.CreateEntry($rel, [System.IO.Compression.CompressionLevel]::Optimal)
                $entryStream = $entry.Open()
                try {
                    $fileStream = [System.IO.File]::OpenRead($src)
                    $fileStream.CopyTo($entryStream)
                } finally {
                    $fileStream.Dispose()
                    $entryStream.Close()
                }
            }
        }
    } finally {
        $zip.Dispose()
    }
}

Rename-Item -Path $zipPath -NewName (Split-Path $dest -Leaf) -Force
Write-Host "XPI собран: $dest" -ForegroundColor Green
