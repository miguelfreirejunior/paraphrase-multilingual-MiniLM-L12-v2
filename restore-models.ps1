$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$chunkRoot = Join-Path $repoRoot '_model_chunks'

if (-not (Test-Path -LiteralPath $chunkRoot)) {
  throw "Chunk directory not found: $chunkRoot"
}

$groups = Get-ChildItem -LiteralPath $chunkRoot -Recurse -File -Filter '*.part*' |
  Group-Object {
    $relative = $_.FullName.Substring($chunkRoot.Length + 1)
    $relative -replace '\.part\d+$', ''
  }

foreach ($group in $groups) {
  $relativeOutput = $group.Name
  $outputPath = Join-Path $repoRoot $relativeOutput
  $outputDir = Split-Path -Parent $outputPath
  New-Item -ItemType Directory -Force -Path $outputDir | Out-Null

  Write-Host "Restoring $relativeOutput"

  $out = [System.IO.File]::Open($outputPath, [System.IO.FileMode]::Create, [System.IO.FileAccess]::Write)
  try {
    $group.Group | Sort-Object Name | ForEach-Object {
      $in = [System.IO.File]::OpenRead($_.FullName)
      try {
        $in.CopyTo($out)
      } finally {
        $in.Dispose()
      }
    }
  } finally {
    $out.Dispose()
  }
}

Write-Host 'Done.'
