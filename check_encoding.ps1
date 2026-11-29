$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== ENCODING DIAGNOSIS ===" -ForegroundColor Green

# 1. Check meta charset
$hasCharset = $content -match 'charset="utf-8"'
Write-Host "1. Meta charset UTF-8: $hasCharset" -ForegroundColor Cyan

# 2. Check for URL-encoded Arabic patterns (the garbled text)
$testPattern = 'Ø§Ù„Ø£Ù„Ø¹Ø§Ø¨'
$foundGarbled = $content -match $testPattern
Write-Host "2. Found URL-encoded Arabic patterns: $foundGarbled" -ForegroundColor Cyan

# 3. Check for actual Arabic Unicode
$hasArabicUnicode = $content -match '[\u0600-\u06FF]'
Write-Host "3. Has actual Arabic Unicode (U+0600-U+06FF): $hasArabicUnicode" -ForegroundColor Cyan

# 4. File info
Write-Host "4. File size: $($content.Length) bytes" -ForegroundColor Cyan

# 5. Show sample of garbled text location
$idx = $content.IndexOf('Ø§Ù„Ø£Ù„Ø¹Ø§Ø¨')
if ($idx -ge 0) {
    $start = [math]::Max(0, $idx - 50)
    $end = [math]::Min($content.Length, $idx + 100)
    Write-Host ("5. Sample garbled at position {0}:" -f $idx) -ForegroundColor Yellow
    Write-Host $content.Substring($start, $end - $start) -ForegroundColor White
}

# 6. Check for JSON data patterns
$hasJsonData = $content -match 'window.__DATA__'
Write-Host "6. Has window.__DATA__: $hasJsonData" -ForegroundColor Cyan

# 7. Check font imports
$hasCairo = $content -match 'family.*Cairo'
$hasChanga = $content -match 'family.*Changa'
$hasPressStart = $content -match 'Press.Start.2P'
Write-Host "7. Cairo font: $hasCairo" -ForegroundColor Cyan
Write-Host "   Changa font: $hasChanga" -ForegroundColor Cyan
Write-Host "   Press Start 2P: $hasPressStart" -ForegroundColor Cyan

# 8. Check if the garbled text is in the embedded JSON data
if ($hasJsonData) {
    $jsonStart = $content.IndexOf('window.__DATA__')
    $jsonEnd = $content.IndexOf('</script>', $jsonStart)
    if ($jsonEnd -gt $jsonStart) {
        $jsonSection = $content.Substring($jsonStart, $jsonEnd - $jsonStart)
        $jsonGarbled = $jsonSection -match 'Ø§'
        Write-Host "8. Garbled text in JSON data: $jsonGarbled" -ForegroundColor Cyan
    }
}

Write-Host ""
Write-Host "=== DIAGNOSIS COMPLETE ===" -ForegroundColor Green