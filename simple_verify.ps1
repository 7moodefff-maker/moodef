$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== SIMPLE MARKETPLACE VERIFICATION ===" -ForegroundColor Green

# Check the cats array
$catsStart = $content.IndexOf('const cats=')
if ($catsStart -ge 0) {
    $catsSection = $content.Substring($catsStart, 400)
    Write-Host "Categories array:" -ForegroundColor Yellow
    Write-Host $catsSection -ForegroundColor White
}

# Count total Arabic characters
$count = 0
for ($i = 0; $i -lt $content.Length; $i++) {
    $c = $content[$i]
    if ([int]$c -ge 0x0600 -and [int]$c -le 0x06FF) { $count++ }
}
Write-Host "Total Arabic Unicode chars in file: $count" -ForegroundColor Green

# Check for marketplace elements
$hasMarketRoot = $content -match 'marketplace-root'
$hasDraw = $content -match 'function draw'
$hasMarketHead = $content -match 'market-head'
$hasMarketGrid = $content -match 'market-grid'
$hasMarketCard = $content -match 'market-card'
Write-Host "marketplace-root: $hasMarketRoot" -ForegroundColor Cyan
Write-Host "draw(): $hasDraw" -ForegroundColor Cyan
Write-Host "market-head: $hasMarketHead" -ForegroundColor Cyan
Write-Host "market-grid: $hasMarketGrid" -ForegroundColor Cyan
Write-Host "market-card: $hasMarketCard" -ForegroundColor Cyan

Write-Host ""
Write-Host "=== VERIFICATION COMPLETE ===" -ForegroundColor Green