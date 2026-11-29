$content = Get-Content "J:\Moodef\index.html" -Raw

# Find the exact string to replace
$oldBytes = [System.Text.Encoding]::UTF8.GetBytes('<span class="market-category">'+esc(x.category)+'</span><span class="market-category">'+(x.status==='sold'?'ØªÙ… Ø§Ù„Ø¨ÙŠØ¹':'Ù…ØªÙˆÙØ±')+'</span>')
$oldStr = [System.Text.Encoding]::UTF8.GetString($oldBytes)

$newStr = '<span class="market-category" '+(x.category==='مستعمل'?'data-condition="used"':x.category==='جديد'?'data-condition="new"':'')+'>'+esc(x.category)+'</span><span class="market-category">'+(x.status==='sold'?'ØªÙ… Ø§Ù„Ø¨ÙŠØ¹':'Ù…ØªÙˆÙØ±')+'</span>'

"Old string found: " + ($content -match [regex]::Escape($oldStr))
"Old string: " + $oldStr
"New string: " + $newStr

$oldEscaped = [regex]::Escape($oldStr)
$content = $content -replace $oldEscaped, $newStr
Set-Content "J:\Moodef\index.html" -Value $content -Encoding UTF8
"Done"