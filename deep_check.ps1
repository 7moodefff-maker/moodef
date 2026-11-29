$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== DEEP ENCODING CHECK ===" -ForegroundColor Green

# Check for the specific mojibake pattern more carefully
$mojibakePattern = 'Ø§Ù„Ø£Ù„Ø¹Ø§Ø¨'
$idx = $content.IndexOf($mojibakePattern)
if ($idx -ge 0) {
    Write-Host "Found mojibake pattern at position: $idx" -ForegroundColor Yellow
    $start = [math]::Max(0, $idx - 100)
    $end = [math]::Min($content.Length, $idx + 200)
    $sample = $content.Substring($start, $end - $start)
    Write-Host "Context: $sample" -ForegroundColor White
} else {
    Write-Host "Mojibake pattern NOT found with direct search" -ForegroundColor Red
}

# Search for any Ø§ pattern (start of Arabic UTF-8 bytes in Latin-1)
$allOslash = [regex]::Matches($content, 'Ø§')
Write-Host "Total 'Ø§' occurrences: $($allOslash.Count)" -ForegroundColor Cyan

# Check a few positions
if ($allOslash.Count -gt 0) {
    $firstIdx = $allOslash[0].Index
    Write-Host "First 'Ø§' at: $firstIdx" -ForegroundColor Cyan
    $context = $content.Substring([math]::Max(0, $firstIdx - 50), 150)
    Write-Host "Context: $context" -ForegroundColor White
}

# Check the JSON data section
$jsonStart = $content.IndexOf('window.__DATA__')
$jsonEnd = $content.IndexOf('</script>', $jsonStart)
if ($jsonEnd -gt $jsonStart) {
    $jsonSection = $content.Substring($jsonStart, $jsonEnd - $jsonStart)
    Write-Host "JSON section length: $($jsonSection.Length)" -ForegroundColor Cyan

    # Search for Arabic in JSON
    $jsonArabic = [regex]::Matches($jsonSection, '[\u0600-\u06FF]')
    Write-Host "Arabic Unicode in JSON: $($jsonArabic.Count)" -ForegroundColor Cyan

    $jsonMojibake = [regex]::Matches($jsonSection, 'Ø§')
    Write-Host "Mojibake 'Ø§' in JSON: $($jsonMojibake.Count)" -ForegroundColor Cyan

    # Show first 500 chars of JSON
    $jsonPreview = $jsonSection.Substring(0, [math]::Min(500, $jsonSection.Length))
    Write-Host "JSON start: $jsonPreview" -ForegroundColor White
}

# Check the first few lines for encoding declaration
$firstLines = $content.Substring(0, 500)
Write-Host "First 500 chars of file:" -ForegroundColor Cyan
Write-Host $firstLines -ForegroundColor White

Write-Host ""
Write-Host "=== DEEP CHECK COMPLETE ===" -ForegroundColor Green