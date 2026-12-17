param([string]$Log, [string]$OutFile)
$ErrorActionPreference = 'Stop'
if (!$Log) {
    $files = Get-ChildItem "$env:LOCALAPPDATA\Roblox\logs" -Filter '*Studio*.log' |
        Sort-Object LastWriteTime -Descending
    foreach ($file in $files) {
        if (Select-String -LiteralPath $file.FullName -SimpleMatch 'CSNAP_DONE|' -Quiet) {
            $Log = $file.FullName
            break
        }
    }
}
if (!$Log) { throw 'No Studio log with CSNAP_DONE. Specify -Log with a saved Output file.' }
$end = Select-String -LiteralPath $Log -Pattern 'CSNAP_DONE\|([\da-fA-F-]+)\|(\d+)\|(\d+)\|' | Select-Object -Last 1
if (!$end) { throw 'Missing CSNAP_DONE. Wait for completion or save Studio Output.' }
$groups = $end.Matches[0].Groups
$id = $groups[1].Value
$count = [int]$groups[2].Value
$length = [int]$groups[3].Value
if ($length -lt 1 -or $count -ne [math]::Ceiling($length / 1200)) { throw 'Invalid size' }
if (!$OutFile) { $OutFile = "snapshot-$id.json" }
$data = New-Object System.IO.MemoryStream
try {
    $next = 1
    Get-Content -LiteralPath $Log | ForEach-Object {
        if ($_ -match "CSNAP\|$id\|(\d+)\|$count\|([a-zA-Z0-9+/=]+)\|") {
            if ([int]$Matches[1] -ne $next) { throw "Expected chunk $next. Check saved Output." }
            $bytes = [Convert]::FromBase64String($Matches[2])
            if ($bytes.Length -ne [math]::Min(1200, $length-$data.Length)) { throw "Bad chunk $next" }
            $data.Write($bytes,0,$bytes.Length)
            $next++
        }
    }
    if ($data.Length -ne $length) { throw "Incomplete export. Missing chunk $next" }
    $utf = New-Object System.Text.UTF8Encoding($false,$true)
    $decoded = $utf.GetString($data.ToArray()) | ConvertFrom-Json
    if ($decoded.schema -ne 1 -or !$decoded.nodes) { throw 'Unexpected report' }
    $dest = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutFile)
    $stream = [IO.File]::Open($dest,[IO.FileMode]::CreateNew)
    try { $data.WriteTo($stream) } finally { $stream.Dispose() }
    Write-Output "$Log -> $dest ($length bytes, $($decoded.nodes.Count) nodes, $($decoded.errorCount) errors, truncated=$([bool]$decoded.truncated))"
} finally { $data.Dispose() }
