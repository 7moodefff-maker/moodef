$filePath = "J:\Moodef\index.html"
$content = Get-Content $filePath -Raw

# Replace the cats array with clean Arabic text
$oldCats = "const cats=['Ø£Ù„Ø¹Ø§Ø¨ Ù ÙŠØ¯ÙŠÙˆ','Ø£Ø¬Ù‡Ø²Ø© Ø£Ù„Ø¹Ø§Ø¨','Ø£Ù„Ø¹Ø§Ø¨ ÙˆØ¥ÙƒØ³Ø³ÙˆØ§Ø±Ø§Øª','Ø¨ÙŠ Ø³ÙŠ Ø¬ÙŠÙ…ÙŠÙ†Ø¬','Ø£Ø®Ø±Ù‰','Ù…Ø³ØªØ¹Ù…Ù„','Ø¬Ø¯ÙŠØ¯'];"
$newCats = "const cats=['ألعاب فيديو','أجهزة ألعاب','ألعاب وإكسسوارات','بي سي جيمينج','أخرى','مستعمل','جديد'];"

if ($content -match 'const cats=') {
    $content = $content -replace 'const cats=\[[^\]]+\];', $newCats
    Set-Content $filePath -Value $content -Encoding UTF8
    Write-Host "Categories array fixed successfully!" -ForegroundColor Green
} else {
    Write-Host "Could not find cats array" -ForegroundColor Red
}