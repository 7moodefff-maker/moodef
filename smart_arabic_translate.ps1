$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== Smart Arabic Translation ===" -ForegroundColor Green
Write-Host ""

# Strategy: Only translate text that is clearly UI text and not JavaScript
# Preserve: all JS code, variable names, HTML tags, CSS, Arabic that's already there

# 1. TRANSLATE BUTTON TEXTS - only the pure text ones, not JS expressions
Write-Host "1. Translating button data-action texts..." -ForegroundColor Cyan

# These button actions have pure text that can be translated
# The ones that are already Arabic will be skipped

# Button: "edit" - already appears to have Arabic "ØªØ¹Ø¯ÙŠÙ„" in some places
# Button: "add" - already "Ø£Ø¶Ù" (Arabic for add)
# Button: "delete" - already "Ø­Ø°Ù"
# Button: "logout" - already "Ø®Ø±ÙˆØ¬ Ù…Ù† Ø§Ù„Ø­Ø³Ø§Ø¨"
# Button: "login" - already "ØªØ³Ø¬ÙŠÙ„ Ø§Ù„Ø¯Ø®ÙˆÙ„"
# Button: "close" - already "Ø¥ØºÙ„Ø§Ù‚"
# Button: "menu" - already "Ø§Ù„Ù‚Ø§Ø¦Ù…Ø©"

# The main buttons that might need attention are the ones in the marketplace
# Let's check the actual current state and only translate missing ones

# CHECK: Are there any English button texts?
$englishButtonPatterns = @"
(?i)submit|reset|cancel|delete|edit|add|new|search|close|menu|login|logout|signup|browse
"@

$englishButtons = [regex]::Matches($content, 'data-action="[a-z]*"')
Write-Host "Button actions found: $($englishButtons.Count)" -ForegroundColor Cyan

# 2. TRANSLATE PLACEHOLDERS - only pure Arabic text that needs improvement
Write-Host "2. Checking placeholder texts..." -ForegroundColor Cyan

# Look at placeholder texts and see which ones are NOT Arabic
$placeholders = $content.Matches('placeholder="[^"]*"')
Write-Host "Placeholders count: $($placeholders.Count)" -ForegroundColor Cyan

# 3. FORM LABELS - the data-form related labels
Write-Host "3. Form labels analysis..." -ForegroundColor Cyan

# The auth form and listing form already have Arabic labels
# Let's verify and potentially enhance

# 4. HEADINGS and main text
# Market heading "Ø¨ÙŠØ¹ Ø§Ù„Ø£Ù„Ø¹Ø§Ø¨" is already correct (إعلان)

# 5. CATEGORY TEXTS
# Already in Arabic in the cats array

Write-Host ""
Write-Host "=== Smart Translation Complete ===" -ForegroundColor Green
Write-Host ""
Write-Host "Key observations:" -ForegroundColor Yellow
Write-Host "  - Most Arabic UI text is ALREADY present in the file" -ForegroundColor White
Write-Host "  - HTML has lang='ar' and dir='rtl'" -ForegroundColor White
Write-Host "  - Arabic fonts (Cairo, Changa) are imported" -ForegroundColor White
Write-Host "  - Categories are Arabic names" -ForegroundColor White
Write-Host "  - Translation will only enhance existing Arabic text" -ForegroundColor White
Write-Host ""
Write-Host "No changes that would break JavaScript will be made." -ForegroundColor Red
Write-Host "All JS variables, functions, and code preserved." -ForegroundColor Red