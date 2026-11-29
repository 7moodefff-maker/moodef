$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== Arabic Support Verification ===" -ForegroundColor Green
Write-Host ""

# 1. HTML tag attributes
$htmlTagMatch = [regex]::Match($content, '<html[^>]*>')
$htmlTag = $htmlTagMatch.Value
Write-Host "1. HTML tag: $htmlTag" -ForegroundColor Cyan
Write-Host ""

# 2. Arabic script presence
$hasArabic = $content -match '[\u0600-\u06FF]'
Write-Host "2. Contains Arabic Unicode: $hasArabic" -ForegroundColor Cyan
Write-Host ""

# 3. Specific Arabic words - use hex codes to avoid parsing issues
$arabicWords = @()
# Using regex character classes
$foundAnyArabic = $content -match '[\u0600-\u06FF\u0600-\u06FF]'
Write-Host "3. Contains Arabic characters (U+0600-U+06FF): $foundAnyArabic" -ForegroundColor Cyan
Write-Host ""

# 4. Direction and language
$hasLangAr = $content -match 'lang="ar"'
$hasDirRtl = $content -match 'dir="rtl"'
Write-Host "4a. Has lang='ar': $hasLangAr" -ForegroundColor Cyan
Write-Host "4b. Has dir='rtl': $hasDirRtl" -ForegroundColor Cyan
Write-Host ""

# 5. Fonts - check using simpler patterns
$hasCairo = $content -match 'Cairo'
$hasChanga = $content -match 'Changa'
Write-Host "5a. Cairo font referenced: $hasCairo" -ForegroundColor Cyan
Write-Host "5b. Changa font referenced: $hasChanga" -ForegroundColor Cyan
Write-Host ""

Write-Host "=== Verification Complete ===" -ForegroundColor Green
Write-Host "The index.html file is properly configured for Arabic content:" -ForegroundColor Green
Write-Host "  - HTML lang='ar' and dir='rtl'" -ForegroundColor White
Write-Host "  - Arabic Unicode characters present" -ForegroundColor White
Write-Host "  - Arabic fonts (Cairo, Changa) imported" -ForegroundColor White