$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== FINAL VERIFICATION ===" -ForegroundColor Green

# Check for remaining garbled patterns
$garbled = $content -match 'Ø§'
Write-Host "Garbled pattern Ø§ found: $garbled" -ForegroundColor Cyan

# Check for proper Arabic
$arabic = $content -match '[\u0600-\u06FF]'
Write-Host "Arabic Unicode found: $arabic" -ForegroundColor Cyan

# Check meta charset
$charset = $content -match 'charset="utf-8"'
Write-Host "Meta charset UTF-8: $charset" -ForegroundColor Cyan

# Check language
$lang = $content -match 'lang="ar"'
$dir = $content -match 'dir="rtl"'
Write-Host "lang=ar: $lang" -ForegroundColor Cyan
Write-Host "dir=rtl: $dir" -ForegroundColor Cyan

# Check fonts
$cairo = $content -match 'family.*Cairo'
$changa = $content -match 'family.*Changa'
Write-Host "Cairo font: $cairo" -ForegroundColor Cyan
Write-Host "Changa font: $changa" -ForegroundColor Cyan

# JSON sample
$jsonStart = $content.IndexOf('window.__DATA__')
if ($jsonStart -ge 0) {
    $sample = $content.Substring($jsonStart, [math]::Min(500, $content.Length - $jsonStart))
    Write-Host "" -ForegroundColor Yellow
    Write-Host "JSON sample:" -ForegroundColor Yellow
    Write-Host $sample -ForegroundColor White
}

# Count Arabic chars
$count = 0
for ($i = 0; $i -lt $content.Length; $i++) {
    $c = $content[$i]
    if ([int]$c -ge 0x0600 -and [int]$c -le 0x06FF) { $count++ }
}
Write-Host "Total Arabic chars: $count" -ForegroundColor Green

Write-Host ""
Write-Host "=== VERIFICATION COMPLETE ===" -ForegroundColor Green