#requires -Version 7.0
[CmdletBinding()]
param([string]$Destination = (Join-Path $PWD 'texture2d.zip'))
$ErrorActionPreference = 'Stop'
$root = Split-Path -LiteralPath $PSScriptRoot
$files = @(foreach ($category in @('atlas','image','others')) {
    $dir = Join-Path $root $category
    Get-ChildItem -LiteralPath $dir -File -Recurse -Filter '*.png' | Sort-Object FullName
})
$zip = [IO.Compression.ZipFile]::Open($Destination, [IO.Compression.ZipArchiveMode]::Create)
try {
    $count = 0
    $files += Get-Item -LiteralPath (Join-Path $root 'texture_version.txt')
    foreach ($file in $files) {
        $name = [IO.Path]::GetRelativePath($root, $file.FullName).Replace('\','/')
        if ($name -like 'image/comic/*') { continue }
        $count++
        [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $file.FullName, "texture2d/$name", [IO.Compression.CompressionLevel]::Optimal)
    }
    Write-Host "$($count - 1) base PNGs"
} finally { $zip.Dispose() }
