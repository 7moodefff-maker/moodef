$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== VERIFICATION OF FIX ===" -ForegroundColor Green

# Check for remaining mojibake
$mojibakeFound = $content -match 'Ø§Ù„'
Write-Host "1. Mojibake patterns still present: $mojibakeFound" -ForegroundColor Cyan

# Check for proper Arabic Unicode
$arabicUnicode = $content -match '[\u0600-\u06FF]'
Write-Host "2. Proper Arabic Unicode: $arabicUnicode" -ForegroundColor Cyan

# Check meta charset
$hasCharset = $content -match 'charset="utf-8"'
Write-Host "3. Meta charset UTF-8: $hasCharset" -ForegroundColor Cyan

# Check font imports
$hasCairo = $content -match 'family.*Cairo'
$hasChanga = $content -match 'family.*Changa'
Write-Host "4. Cairo font: $hasCairo" -ForegroundColor Cyan
Write-Host "   Changa font: $hasChanga" -ForegroundColor Cyan

# Check language attributes
$hasLangAr = $content -match 'lang="ar"'
$hasDirRtl = $content -match 'dir="rtl"'
Write-Host "5. lang='ar': $hasLangAr" -ForegroundColor Cyan
Write-Host "   dir='rtl': $hasDirRtl" -ForegroundColor Cyan

# Sample from JSON
$jsonStart = $content.IndexOf('window.__DATA__')
if ($jsonStart -ge 0) {
    $sample = $content.Substring($jsonStart, [math]::Min(400, $content.Length - $jsonStart))
    Write-Host "6. JSON sample:" -ForegroundColor Yellow
    Write-Host $sample -ForegroundColor White
}

# Count Arabic characters in whole file
$arabicCount = 0
for ($i = 0; $i -lt $content.Length; $i++) {
    $c = $content[$i]
    if ([int]$c -ge 0x0600 -and [int]$c -le 0x06FF) { $arabicCount++ }
}
Write-Host "7. Total Arabic chars in file: $arabicCount" -ForegroundColor Green

Write-Host ""
Write-Host "=== VERIFICATION COMPLETE ===" -ForegroundColor Green