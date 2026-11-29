$filePath = "J:\Moodef\index.html"
$backupPath = "J:\Moodef\index.html.backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')_v2"
Copy-Item $filePath $backupPath
Write-Host "Backup created: $backupPath" -ForegroundColor Cyan

# Read file as RAW BYTES
$bytes = [System.IO.File]::ReadAllBytes($filePath)
Write-Host "File size: $($bytes.Length) bytes" -ForegroundColor Cyan

# Find the JSON section in bytes
# Search for "window.__DATA__" in bytes
$searchBytes = [System.Text.Encoding]::UTF8.GetBytes("window.__DATA__")
$jsonStart = -1
for ($i = 0; $i -le $bytes.Length - $searchBytes.Length; $i++) {
    $match = $true
    for ($j = 0; $j -lt $searchBytes.Length; $j++) {
        if ($bytes[$i + $j] -ne $searchBytes[$j]) { $match = $false; break }
    }
    if ($match) { $jsonStart = $i; break }
}

if ($jsonStart -eq -1) {
    Write-Host "ERROR: Could not find JSON section in bytes" -ForegroundColor Red
    exit 1
}

Write-Host "JSON start at byte: $jsonStart" -ForegroundColor Cyan

# Find </script> after JSON start
$endSearch = [System.Text.Encoding]::UTF8.GetBytes("</script>")
$jsonEnd = -1
for ($i = $jsonStart; $i -le $bytes.Length - $endSearch.Length; $i++) {
    $match = $true
    for ($j = 0; $j -lt $endSearch.Length; $j++) {
        if ($bytes[$i + $j] -ne $endSearch[$j]) { $match = $false; break }
    }
    if ($match) { $jsonEnd = $i + $endSearch.Length; break }
}

if ($jsonEnd -eq -1) {
    Write-Host "ERROR: Could not find </script> after JSON" -ForegroundColor Red
    exit 1
}

Write-Host "JSON end at byte: $jsonEnd" -ForegroundColor Cyan
Write-Host "JSON byte length: $($jsonEnd - $jsonStart)" -ForegroundColor Cyan

# Extract JSON section as bytes
$jsonBytes = $bytes[$jsonStart..($jsonEnd - 1)]

# Now interpret these bytes as ISO-8859-1 (Latin-1) and re-encode as UTF-8
# This is the key fix: the bytes currently represent UTF-8 encoded Arabic,
# but they were misinterpreted as Latin-1 characters when saved.
# So we need to: take the bytes -> treat as Latin-1 string -> get UTF-8 bytes of that string

$latin1String = [System.Text.Encoding]::GetEncoding("ISO-8859-1").GetString($jsonBytes)
$fixedJsonBytes = [System.Text.Encoding]::UTF8.GetBytes($latin1String)

Write-Host "Fixed JSON byte length: $($fixedJsonBytes.Length)" -ForegroundColor Cyan

# Verify the fix by checking a sample
$sampleUtf8 = [System.Text.Encoding]::UTF8.GetString($fixedJsonBytes, 0, [math]::Min(500, $fixedJsonBytes.Length))
Write-Host "Sample fixed JSON:" -ForegroundColor Yellow
Write-Host $sampleUtf8 -ForegroundColor White

# Check if Arabic text appears correctly now
if ($sampleUtf8 -match '[\u0600-\u06FF]') {
    Write-Host "SUCCESS: Arabic Unicode found in fixed JSON!" -ForegroundColor Green
} else {
    Write-Host "WARNING: No Arabic Unicode in sample" -ForegroundColor Yellow
}

# Replace in the byte array
$newBytes = [System.Collections.Generic.List[byte]]::new()
$newBytes.AddRange($bytes[0..($jsonStart - 1)])
$newBytes.AddRange($fixedJsonBytes)
$newBytes.AddRange($bytes[$jsonEnd..($bytes.Length - 1)])

# Write back
[System.IO.File]::WriteAllBytes($filePath, $newBytes.ToArray())
Write-Host "File written successfully!" -ForegroundColor Green

Write-Host ""
Write-Host "=== FIX COMPLETE ===" -ForegroundColor Green