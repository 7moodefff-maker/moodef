$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== FULL JSON VERIFICATION ===" -ForegroundColor Green

$jsonStart = $content.IndexOf('window.__DATA__')
if ($jsonStart -ge 0) {
    # Get a larger sample
    $sample = $content.Substring($jsonStart, [math]::Min(3000, $content.Length - $jsonStart))
    Write-Host "JSON sample (3000 chars):" -ForegroundColor Yellow
    Write-Host $sample -ForegroundColor White
}

# Check for any remaining garbled patterns
$garbledPatterns = @('Ø£', 'Ø¨', 'Øª', 'Ø¬', 'Ø­', 'Ø®', 'Ø¯', 'Ø±', 'Ø³', 'Ø´', 'Øµ', 'Ø¶', 'Ø·', 'Ø¹', 'Øº', 'Ù', 'Ù‚', 'Ùƒ', 'Ù„', 'Ù…', 'Ù†', 'Ùˆ', 'ÙŠ', 'Ù‰', 'Ø¥', 'Ø¦', 'Ø§', 'Ø¥', 'Ø¦')
$anyGarbled = $false
foreach ($p in $garbledPatterns) {
    if ($content -match $p) {
        Write-Host "Found garbled: $p" -ForegroundColor Red
        $anyGarbled = $true
    }
}
if (-not $anyGarbled) {
    Write-Host "No garbled patterns found!" -ForegroundColor Green
}

Write-Host ""
Write-Host "=== VERIFICATION COMPLETE ===" -ForegroundColor Green