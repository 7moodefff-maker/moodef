$content = Get-Content "J:\Moodef\index.html" -Raw

# Use here-strings to avoid PowerShell parsing issues
$old = @'
<span class="market-category">'+esc(x.category)+'</span><span class="market-category">'+(x.status==='sold'?'ØªÙ… Ø§Ù„Ø¨ÙŠØ¹':'Ù…ØªÙˆÙØ±')+'</span>
'@

$new = @'
<span class="market-category" '+(x.category==='مستعمل'?'data-condition="used"':x.category==='جديد'?'data-condition="new"':'')+'>'+esc(x.category)+'</span><span class="market-category">'+(x.status==='sold'?'ØªÙ… Ø§Ù„Ø¨ÙŠØ¹':'Ù…ØªÙˆÙØ±')+'</span>
'@

$oldEscaped = [regex]::Escape($old)
$newEscaped = $new

$content = $content -replace $oldEscaped, $newEscaped
Set-Content "J:\Moodef\index.html" -Value $content -Encoding UTF8
"Done"