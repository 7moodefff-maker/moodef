$filePath = "J:\Moodef\index.html"
$backupPath = "J:\Moodef\index.html.backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')_v3"
Copy-Item $filePath $backupPath
Write-Host "Backup created: $backupPath" -ForegroundColor Cyan

# Read file as RAW BYTES
$bytes = [System.IO.File]::ReadAllBytes($filePath)
Write-Host "File size: $($bytes.Length) bytes" -ForegroundColor Cyan

# Find the JSON section in bytes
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
    Write-Host "ERROR: Could not find JSON section" -ForegroundColor Red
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
    Write-Host "ERROR: Could not find </script>" -ForegroundColor Red
    exit 1
}

Write-Host "JSON end at byte: $jsonEnd" -ForegroundColor Cyan

# Extract JSON section as bytes
$jsonBytes = New-Object byte[] ($jsonEnd - $jsonStart)
[Array]::Copy($bytes, $jsonStart, $jsonBytes, 0, $jsonEnd - $jsonStart)

# CORRECT FIX ALGORITHM:
# Current bytes = UTF-8 encoding of (Latin-1 misinterpretation of original UTF-8)
# Step 1: Decode current bytes as UTF-8 to get the Latin-1 string
$latin1String = [System.Text.Encoding]::UTF8.GetString($jsonBytes)

# Step 2: Encode that string as Latin-1 (ISO-8859-1) to get original UTF-8 bytes
$originalUtf8Bytes = [System.Text.Encoding]::GetEncoding("ISO-8859-1").GetBytes($latin1String)

# Step 3: Decode those bytes as UTF-8 to get correct Arabic text
$fixedJsonString = [System.Text.Encoding]::UTF8.GetString($originalUtf8Bytes)

# Step 4: Encode back to UTF-8 bytes for storage
$fixedJsonBytes = [System.Text.Encoding]::UTF8.GetBytes($fixedJsonString)

Write-Host "Fixed JSON byte length: $($fixedJsonBytes.Length)" -ForegroundColor Cyan

# Verify the fix
$sampleFixed = $fixedJsonString.Substring(0, [math]::Min(500, $fixedJsonString.Length))
Write-Host "Sample fixed JSON:" -ForegroundColor Yellow
Write-Host $sampleFixed -ForegroundColor White

# Check for Arabic Unicode
$arabicCount = 0
for ($i = 0; $i -lt $fixedJsonString.Length; $i++) {
    $c = $fixedJsonString[$i]
    if ([int]$c -ge 0x0600 -and [int]$c -le 0x06FF) { $arabicCount++ }
}
Write-Host "Arabic Unicode characters found: $arabicCount" -ForegroundColor Green

if ($arabicCount -eq 0) {
    Write-Host "ERROR: No Arabic found after fix!" -ForegroundColor Red
    exit 1
}

# Build new byte array
$newBytes = New-Object byte[] ($bytes.Length - $jsonBytes.Length + $fixedJsonBytes.Length)
$destIndex = 0

# Copy before JSON
[Array]::Copy($bytes, 0, $newBytes, 0, $jsonStart)
$destIndex = $jsonStart

# Copy fixed JSON
[Array]::Copy($fixedJsonBytes, 0, $newBytes, $destIndex, $fixedJsonBytes.Length)
$destIndex += $fixedJsonBytes.Length

# Copy after JSON
$afterJsonStart = $jsonEnd
$afterJsonLen = $bytes.Length - $afterJsonStart
[Array]::Copy($bytes, $afterJsonStart, $newBytes, $destIndex, $afterJsonLen)

# Write back
[System.IO.File]::WriteAllBytes($filePath, $newBytes)
Write-Host "File written successfully! New size: $($newBytes.Length) bytes" -ForegroundColor Green

Write-Host ""
Write-Host "=== FIX COMPLETE ===" -ForegroundColor Green