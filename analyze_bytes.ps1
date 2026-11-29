$originalBackup = "J:\Moodef\index.html.backup_20261129_203750"
$bytes = [System.IO.File]::ReadAllBytes($originalBackup)

# Find the JSON section
$searchBytes = [System.Text.Encoding]::UTF8.GetBytes("window.__DATA__")
$jsonStart = -1
for ($i = 0; $i -le $bytes.Length - $searchBytes.Length; $i++) {
    $match = $true
    for ($j = 0; $j -lt $searchBytes.Length; $j++) {
        if ($bytes[$i + $j] -ne $searchBytes[$j]) { $match = $false; break }
    }
    if ($match) { $jsonStart = $i; break }
}

# Find the "n":" pattern for ps1
$searchN = [System.Text.Encoding]::UTF8.GetBytes('"n":"')
$nStart = -1
for ($i = $jsonStart; $i -le $bytes.Length - $searchN.Length; $i++) {
    $match = $true
    for ($j = 0; $j -lt $searchN.Length; $j++) {
        if ($bytes[$i + $j] -ne $searchN[$j]) { $match = $false; break }
    }
    if ($match) { $nStart = $i + $searchN.Length; break }
}

if ($nStart -eq -1) {
    Write-Host "Could not find name field" -ForegroundColor Red
    exit 1
}

Write-Host "Found name field at byte: $nStart" -ForegroundColor Cyan

# Read bytes until closing quote
$quoteByte = [byte]34  # "
$valueStart = $nStart
$valueEnd = -1
for ($i = $valueStart; $i -lt $bytes.Length; $i++) {
    if ($bytes[$i] -eq $quoteByte) { $valueEnd = $i; break }
}

if ($valueEnd -eq -1) {
    Write-Host "Could not find closing quote" -ForegroundColor Red
    exit 1
}

$valueBytes = New-Object byte[] ($valueEnd - $valueStart)
[Array]::Copy($bytes, $valueStart, $valueBytes, 0, $valueEnd - $valueStart)

Write-Host "Raw bytes of the name value:" -ForegroundColor Yellow
$hex = ""
for ($i = 0; $i -lt $valueBytes.Length; $i++) {
    $hex += $valueBytes[$i].ToString("X2") + " "
}
Write-Host $hex -ForegroundColor White

# Also show as UTF-8 string
$utf8Str = [System.Text.Encoding]::UTF8.GetString($valueBytes)
Write-Host "As UTF-8 string: $utf8Str" -ForegroundColor White

# Also show as Latin-1 string
$latin1Str = [System.Text.Encoding]::GetEncoding("ISO-8859-1").GetString($valueBytes)
Write-Host "As Latin-1 string: $latin1Str" -ForegroundColor White

# Now let's see what the CORRECT Arabic should be
# "سوني 1" in UTF-8 = D8 B3 D9 88 D9 86 D9 8A 20 31
Write-Host "" -ForegroundColor Cyan
Write-Host "Expected 'سوني 1' UTF-8 bytes:" -ForegroundColor Cyan
$expected = [System.Text.Encoding]::UTF8.GetBytes("سوني 1")
$expectedHex = ""
for ($i = 0; $i -lt $expected.Length; $i++) {
    $expectedHex += $expected[$i].ToString("X2") + " "
}
Write-Host $expectedHex -ForegroundColor Green

# Now check if the value bytes match expected UTF-8
if ($valueBytes.Length -eq $expected.Length) {
    $match = $true
    for ($i = 0; $i -lt $valueBytes.Length; $i++) {
        if ($valueBytes[$i] -ne $expected[$i]) { $match = $false; break }
    }
    Write-Host "Matches expected UTF-8: $match" -ForegroundColor Yellow
} else {
    Write-Host "Length mismatch: value=$($valueBytes.Length), expected=$($expected.Length)" -ForegroundColor Red
}